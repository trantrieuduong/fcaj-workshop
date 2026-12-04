---
title: "Week 6 Worklog"
date: 2026-11-14
weight: 6
chapter: false
pre: " <b> 1.6. </b> "
---


### Week 6 Objectives:

* Complete theoretical knowledge on identity and access management, and security on AWS via the Module 05 lecture video series.
* Implement hands-on labs on the web system following the roadmap: Granting Authorization with IAM Role (Lab 48), Limiting Permissions with IAM Permission Boundary, Managing Resources with Tags & Resource Groups (Lab 27), Controlling EC2 Access with Resource Tags (Lab 28), Configuring IAM Role & Condition (Lab 44), Data Encryption at Rest with AWS KMS (Lab 33), Optimizing EC2 Costs with Lambda (Lab 22), and Enabling AWS Security Hub.

### Tasks to be carried out this week:
| Day | Task Content | Start Date | Completion Date | Reference Material |
| :--- | :--- | :---: | :---: | :--- |
| **2** | **Topic: Overview of AWS Security, Identity & Module 05 Theory** <br>• *Knowledge:* Shared Responsibility Model, core components of IAM (User, Group, Role, Policy, AWS STS), application user management service Amazon Cognito, multi-account management with AWS Organizations, single sign-on with IAM Identity Center, encryption key management with AWS KMS, and compliance assessment via AWS Security Hub.<br>• *Action:* Watch the YouTube lecture video series, take technical notes. | 11/09/2026 | 11/09/2026 | [Module 05-01](https://www.youtube.com/watch?v=tsobAlSg19g), [Module 05-02](https://www.youtube.com/watch?v=N_vlJGAqZxo), [Module 05-03](https://www.youtube.com/watch?v=pZ2fgEFK3Vs), [Module 05-04](https://www.youtube.com/watch?v=5oQY8Rogz9Y), [Module 05-05](https://www.youtube.com/watch?v=NW1xrMkNMjU), [Module 05-06](https://www.youtube.com/watch?v=GMihNQojhZc), [Module 05-07](https://www.youtube.com/watch?v=clj2E0rNBEs), [Module 05-08](https://www.youtube.com/watch?v=0SdpD2GPYz4) |
| **3** | **Topic: Optimizing EC2 Costs with Lambda (Lab 22) & Managing Resources with Tags (Lab 27)** <br>• *Knowledge:* Automating EC2 start/stop schedules based on tags using AWS Lambda and EventBridge Scheduler integrated with Slack Webhooks; principles of resource tagging and grouping management with Resource Groups.<br>• *Practice:* Create VPC, Security Group, EC2 instance tagged with auto; configure Slack Webhook; deploy 2 Lambda functions to automatically start/stop instances on schedule; practice tagging EC2 instances and creating Resource Groups filtered by tags via AWS Management Console and AWS CLI. | 11/10/2026 | 11/10/2026 | [Optimizing EC2 with Lambda](https://000022.awsfcaj.com/), [Manage Resources with Tags](https://000027.awsfcaj.com/) |
| **4** | **Topic: Managing EC2 Access with Resource Tags (Lab 28) & Data Encryption with KMS (Lab 33)** <br>• *Knowledge:* Controlling EC2 administrative actions based on Resource Tags and Regions via IAM Policies; principles of SSE-KMS storage encryption on S3, logging Data Events with CloudTrail, and querying logs via Athena.<br>• *Practice:* Create 5 IAM policies controlling EC2 permissions based on Team=Alpha tag and us-east-1/us-west-1 Regions, attach to roles and test; create a symmetric KMS key, configure an S3 bucket with SSE-KMS encryption enabled, configure CloudTrail logging, and use Athena to query event logs. | 11/11/2026 | 11/11/2026 | [Managing EC2 Access with Tags](https://000028.awsfcaj.com/), [Encryption at Rest with AWS KMS](https://000033.awsfcaj.com/) |
| **5** | **Topic: Enabling AWS Security Hub (Lab 40) & Configuring IAM Role Condition (Lab 44)** <br>• *Knowledge:* Security assessment and compliance scoring based on CIS Benchmark and PCI DSS standards using Security Hub CSPM; Assume Role mechanism with IP condition (aws:SourceIp) and time condition (aws:CurrentTime).<br>• *Practice:* Enable Security Hub CSPM along with AWS Config, check Security Score, and disable non-applicable controls; create user group and test user, configure lab44-RoleFullAccess role with IP and time conditions, and verify that role switching is blocked when violating conditions. | 11/12/2026 | 11/12/2026 | [Enable AWS Security Hub](https://000040.awsfcaj.com/), [IAM Role & Condition](https://000044.awsfcaj.com/) |
| **6** | **Topic: Granting EC2 Authorization via IAM Role (Lab 48) & Limiting Permissions with IAM Permission Boundary** <br>• *Knowledge:* Secure temporary credential mechanism via EC2 Instance Profile replacing hardcoded Access Keys; controlling maximum permission ceilings using Permission Boundary combined with Identity-based Policies.<br>• *Practice:* Write Python code to upload files to S3 using Access Keys, then transition to attaching an IAM Role to EC2 for keyless uploads; create a policy restricted to the Singapore Region, attach Permission Boundary to ec2-admin user, and verify access denial when operating in the Sydney Region; perform comprehensive resource cleanup. | 11/13/2026 | 11/13/2026 | [Granting Authorization with IAM Role](https://000048.awsfcaj.com/) |


### Week 6 Achievements:
* Mastered fundamental knowledge of AWS security: Shared Responsibility Model, core IAM components (User, Group, Policy, Role), AWS STS, Cognito, Organizations, IAM Identity Center, KMS, and Security Hub.
* Practiced secure application authorization: Replaced hardcoded Access Keys/Secret Keys in source code with IAM Roles attached to EC2 Instance Profiles for uploading objects to S3.
* Implemented granular access control mechanisms: Used Permissions Boundary to restrict operational regions (Singapore), Switch Role with source IP and time conditions, and 5 IAM policies controlling EC2 access based on the Team=Alpha tag.
* Applied resource tagging and Tag-based Resource Groups to classify, organize, and manage resources across environments (Test, UAT); managed tags and performed queries via AWS CLI.
* Implemented data encryption with customer managed KMS keys (SSE-KMS) on S3, verifying that accounts lacking kms:Decrypt permissions were denied access.
* Monitored and audited operations: Enabled CloudTrail Data Events and queried API call history using Athena; leveraged Security Hub CSPM and AWS Config to monitor Security Scores against CIS and PCI DSS standards.
* Automated operations: Developed 2 Lambda functions (Python) to start/stop EC2 instances based on tags, scheduled via EventBridge Scheduler, and sent notifications via Slack Webhook.
* Maintained standard practice of cleaning up experimental resources upon completion to avoid incurring unwanted costs.
