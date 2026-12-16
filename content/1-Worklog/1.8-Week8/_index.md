---
title: "Week 8 Worklog"
date: 2026-11-28
weight: 8
chapter: false
pre: " <b> 1.8. </b> "
---

### Week 8 Objectives:

* Hold a team kickoff meeting to finalize the workshop topic (**AI SpeakApp** – An AI-powered real-time English speaking practice application on AWS), project scope, and role division between the Design sub-team and the Implementation sub-team.
* Research technical specifications, operational mechanics, and service quotas of core AWS components: Amazon Bedrock (Nova 2.5 Sonic), AWS Lambda, Amazon API Gateway, Amazon Cognito, Amazon SQS, and Amazon DynamoDB.
* Study the temporary credential issuance model for browsers via AWS STS (Voice Broker) and private audio upload via Amazon S3 Presigned URLs.

### Tasks to be carried out this week:
| Day | Task | Start Date | Completion Date | Reference Material |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Topic: Workshop Kickoff Meeting & Finalizing AI SpeakApp Problem Scope**<br>• *Activities:* Discuss with team members to define practical problem statements (lack of real-time English speaking practice, high latency in chained STT -> LLM -> TTS pipelines, browser credential exposure risks, and AI cost/quota control). Agree on out-of-scope items (building detailed frontend code from scratch, phoneme-level pronunciation scoring, multi-language support, CI/CD pipeline).<br>• *Role assignment:* Split into the Design sub-team (architecture, data flows, security, cost estimation) and the Implementation sub-team (AWS infrastructure provisioning and service configuration). | 11/23/2026 | 11/23/2026 | [AI SpeakApp Workshop Overview](../../2-Proposal/) |
| **3** | **Topic: Researching Amazon Bedrock Nova 2.5 Sonic & Bidirectional Streaming**<br>• *Knowledge:* Study the Nova 2.5 Sonic model with low-latency Speech-to-Speech capabilities via the `InvokeModelWithBidirectionalStream` API; verify In-Region routing requirements in Asia Pacific (Tokyo - `ap-northeast-1`).<br>• *Technical analysis:* Examine reusing a single model for both real-time voice conversations and asynchronous transcript analysis by sending `TEXT` events (`contentStart` with role `USER`, `textInput`) and receiving structured JSON output; note the default limit of 20 concurrent bidirectional streaming sessions per account per Region. | 11/24/2026 | 11/24/2026 | [Amazon Bedrock User Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/) |
| **4** | **Topic: Studying the Voice Broker Mechanism (AWS STS) & Audio Upload via Presigned URLs**<br>• *Knowledge:* Research issuing short-lived, least-privilege AWS credentials from Lambda (API) via `sts:AssumeRole` on the IAM Role (Sonic), using a session policy scoped strictly to `bedrock:InvokeModel` on the model ARN and a `userId` session tag for traceability.<br>• *Storage security:* Study generating short-lived Presigned URLs using Lambda's execution role with `s3:PutObject` scoped to the Audio prefix, allowing the browser to PUT recordings directly to the private S3 Audio bucket without direct IAM credentials. | 11/25/2026 | 11/25/2026 | [AWS STS Documentation](https://docs.aws.amazon.com/STS/latest/APIReference/), [Amazon S3 Presigned URLs](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-presigned-url.html) |
| **5** | **Topic: Studying Serverless Orchestration, SQS Queues & DynamoDB Storage**<br>• *Knowledge:* Study how Amazon API Gateway integrates with Cognito Authorizer for JWT validation, and how Amazon SQS plus a Dead-Letter Queue (DLQ) decouple mistake analysis from real-time voice sessions.<br>• *Operational constraints:* Analyze concurrency limits on Lambda (Worker) and SQS alongside retry/backoff handling for throttling so background analysis does not exhaust Nova 2.5 Sonic's 20-session quota; study DynamoDB conditional writes, `expiresAt`, and TTL for voice session state management. | 11/26/2026 | 11/26/2026 | [Amazon SQS Developer Guide](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/), [Amazon DynamoDB Developer Guide](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/) |
| **6** | **Topic: Consolidating Technical Specifications, Quotas & Aligning Design Direction**<br>• *Execution:* Consolidate technical constraints (HTTPS requirement for browser microphone access, minimum STS credential lifetime exceeding a 5-minute session—requiring `maxSeconds` and heartbeats, separating Web UI and Audio S3 buckets, and separate speech/text pricing tiers in Bedrock).<br>• *Team alignment:* Discuss findings with the Design partner and Implementation sub-team representatives to finalize the six-layer architecture baseline before moving to detailed design in Week 9. | 11/27/2026 | 11/27/2026 | [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html) |

### Week 8 Achievements:

* Finalized the **AI SpeakApp** workshop topic, functional scope, and clear responsibility split between the Design and Implementation sub-teams.
* Gained a solid understanding of core AWS service mechanics and quotas for the six-layer architecture, especially `InvokeModelWithBidirectionalStream` on Amazon Bedrock Nova 2.5 Sonic.
* Identified solutions for key security and operational bottlenecks: using a Voice Broker (STS) with narrow session policies, short-lived Presigned URLs for audio uploads, and decoupling analysis via SQS + DLQ with concurrency controls.
* Aligned technical specifications and baseline constraints across both sub-teams for detailed design in Week 9.
