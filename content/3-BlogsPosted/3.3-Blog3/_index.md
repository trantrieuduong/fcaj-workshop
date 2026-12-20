---
title: "Blog 3"
date: 2026-12-14
weight: 3
chapter: false
pre: " <b> 3.3. </b> "
---

# BEYOND RETRY: BUILDING A SELF-HEALING DATA RECONCILIATION PIPELINE FOR AWS SERVERLESS SYSTEMS

**Author:** [Nguyen Tan Thanh](https://www.facebook.com/tan.thanh.302451/)

The audio file was clearly uploaded to Amazon S3 successfully, so why is the application still stuck in the "processing" state?

This is a scenario that can occur in Serverless systems spanning multiple AWS services. An operation may succeed in one service but fail in another, leaving data states inconsistent across components.

For example, an application allows users to upload audio files to Amazon S3 while session details and processing status are stored in Amazon DynamoDB. After the file upload succeeds, an AWS Lambda function responsible for updating the session status in DynamoDB encounters an error.

The system can retry via Amazon SQS, but if all retries fail, the message is eventually moved to a Dead-Letter Queue (DLQ). At that point, the file exists on S3, yet the metadata in DynamoDB has not been updated.

Retries can handle transient errors, but are they enough to guarantee data consistency across multiple services?

The Self-Healing Data Reconciliation Pipeline architecture is designed to detect, classify, and recover inconsistent data states in AWS Serverless applications.

### WHY RETRY ALONE IS NOT ENOUGH

In an Event-Driven architecture, services typically communicate through events or messages instead of executing everything within a single transaction. While this brings scalability and loose coupling, it also introduces edge cases to account for.

**Failure scenario:**

1. The user successfully uploads an audio file to Amazon S3.
2. S3 emits an event notifying of the new object.
3. Lambda receives the event and attempts to update metadata in DynamoDB.
4. Lambda fails while updating DynamoDB.
5. SQS retries the message according to configuration.
6. After exceeding the maximum receive count, the message is sent to the DLQ.

**Result:**

* **Amazon S3:** The audio file still exists.
* **Amazon DynamoDB:** The session remains in the `UPLOADING` state.
* **Application:** Displays a status that does not reflect actual state.

The issue is that Retry mainly re-executes a failed operation; it does not automatically inspect and repair data that has already drifted out of sync across services. Therefore, the system needs a Data Reconciliation mechanism.

### SOLUTION ARCHITECTURE

![Self-Healing Data Reconciliation Pipeline Architecture](/images/3-BlogsPosted/post3.jpg)

* **Amazon S3:** Stores audio files.
* **Amazon DynamoDB:** Stores metadata and session status.
* **Amazon EventBridge:** Receives and routes events.
* **Amazon SQS + DLQ:** Buffers messages, handles retries, and isolates failed messages.
* **AWS Lambda:** Processes events, detects discrepancies, and recovers data.
* **EventBridge Scheduler:** Triggers periodic reconciliation.
* **Amazon CloudWatch:** Monitors logs, metrics, and alarms.
* **S3 Inventory:** Provides object listings for auditing.
* **AWS Glue:** Processes and normalizes reconciliation data.
* **Amazon Athena:** Queries data for analysis.

The reconciliation workflow is divided into four steps:

#### 1. DETECTION - IDENTIFYING INCONSISTENT DATA

A Lambda function is triggered periodically via EventBridge Scheduler.

The function performs:

* Querying DynamoDB for sessions remaining in the `UPLOADING` state longer than a defined threshold.
* Using a DynamoDB GSI to locate candidate records.
* Re-reading from the base table to verify the current state.
* Calling Amazon S3 `HeadObject` to verify whether the corresponding object exists.

Note: DynamoDB GSIs are eventually consistent, so query results should only be used to identify candidate records. Always verify the current state against the base table before recovery.

#### 2. CLASSIFICATION - CATEGORIZING DISCREPANCIES

After inspection, the system classifies scenarios into:

* S3 has the object, but the DynamoDB session is still in `UPLOADING`.
* S3 does not have the object, but DynamoDB metadata still references it.
* S3 has the object, but DynamoDB has no corresponding metadata.

Classification allows the system to choose the appropriate remediation rather than applying a single recovery action to every case.

#### 3. RECOVERY - RESTORING DATA CONSISTENCY

Records identified as inconsistent are sent to a Recovery Queue.

The Recovery Worker (Lambda) consumes the message and performs:

* Re-reading the current session state.
* Checking object existence on S3.
* Determining the appropriate recovery action.
* Updating DynamoDB using a Conditional Write.

When the object exists but metadata was not updated, the worker can transition the session to the appropriate next state. Using `ConditionExpression` prevents overwriting data if the state changed after reconciliation detected the discrepancy.

#### 4. IDEMPOTENCY & EXCEPTION HANDLING

A critical concern in distributed systems is that the same message may be processed multiple times. Therefore, the Recovery Worker must ensure Idempotency:

* Verify state before performing an update.
* Execute actions only when conditions match.
* Avoid side effects when receiving duplicate messages.
* Route cases that cannot be auto-recovered to a DLQ or manual review workflow.

Additionally, configure a Grace Period to avoid triggering reconciliation too early while the initial processing flow is still in flight.

Beyond scheduled detection, the system can be extended for batch data auditing using:

* **Amazon S3 Inventory:** Generates periodic reports of objects in S3.
* **Amazon DynamoDB Export to S3:** Exports DynamoDB data to S3 for analysis (requires DynamoDB Point-in-Time Recovery - PITR).
* **AWS Glue:** Catalogs and processes exported data.
* **Amazon Athena:** Queries data to detect inconsistent records.

Processing flow:

`S3 Inventory + DynamoDB Export -> S3 -> AWS Glue -> Amazon Athena`

For example, queries can locate:

* Objects existing in S3 without corresponding metadata.
* Metadata referencing objects missing from S3.
* Sessions whose status has remained unchanged for an extended period.

Key distinction: S3 Inventory is meant for periodic audits, not real-time detection. Thus, it complements the reconciliation workflow rather than replacing Event-Driven Processing.

### CONCLUSION

From designing this architecture, three key takeaways emerge:

1. Retry helps re-run failed operations, but does not guarantee cross-service data consistency.
2. In Event-Driven systems, duplicate events and duplicate messages must be anticipated; handlers should be designed to execute safely when repeated.
3. Event-driven processing provides fast reactions to events, while reconciliation audits and catches discrepancies that normal flows may miss.

### REFERENCES

* [Amazon S3 Event Notifications](https://docs.aws.amazon.com/AmazonS3/latest/userguide/EventNotifications.html)
* [Using Lambda with Amazon SQS](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html)
* [DynamoDB Condition Expressions](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Expressions.ConditionExpressions.html)
* [Amazon EventBridge Scheduler](https://docs.aws.amazon.com/scheduler/latest/UserGuide/what-is-scheduler.html)
* [Amazon S3 Inventory](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-inventory.html)
* [Exporting DynamoDB table data to S3](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/S3DataExport.HowItWorks.html)
* [Original post on AWS Study Group](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2371631426935149)
