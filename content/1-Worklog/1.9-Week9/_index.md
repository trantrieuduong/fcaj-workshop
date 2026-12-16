---
title: "Week 9 Worklog"
date: 2026-12-05
weight: 9
chapter: false
pre: " <b> 1.9. </b> "
---

### Week 9 Objectives:

* Collaborate within the Design sub-team to finalize the 13-step processing flow, DynamoDB/S3 storage design, and multi-layered security requirements for handoff to the Implementation sub-team.
* Build traffic assumptions for 100 monthly active users (MAU) and produce a detailed deployment cost estimate using AWS Pricing Calculator.
* Design user-experience test scenarios on the web interface in preparation for Week 10 testing and support the Implementation sub-team during setup.

### Tasks to be carried out this week:
| Day | Task | Start Date | Completion Date | Reference Material |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Topic: Finalizing the 13-Step Flow & Storage Design (DynamoDB, S3)**<br>• *Flow design:* Work with the Design partner to finalize the 13-step end-to-end request flow across the six layers (CloudFront/WAF -> Cognito/API Gateway -> Lambda Voice Broker -> STS -> Nova 2.5 Sonic -> SQS/Worker -> DynamoDB/S3).<br>• *Data storage:* Align on the schema of four DynamoDB tables (`Topics`, `Transcripts`, `Mistakes`, `VoiceSessions` with `sessionId`, `status`, `startedAt`, `expiresAt`, `secondsUsed`, daily counter, global open-session counter, and `voice_enabled` flag) and two separate S3 buckets (`Web UI` and private `Audio`). | 11/30/2026 | 11/30/2026 | [Amazon DynamoDB Best Practices](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/best-practices.html) |
| **3** | **Topic: Designing Multi-Layered Security Controls & Handing Off Specifications**<br>• *Security:* Detail security controls including CloudFront HTTPS + OAC, two AWS WAF Web ACLs (`us-east-1` for CloudFront and `ap-northeast-1` for API Gateway with rate-based rules), Cognito JWT Authorizer, least-privilege execution roles for Lambda (API) and Lambda (Worker), and `expiresAt` slot release independent of TTL deletion timing.<br>• *Handoff:* Finalize technical parameters and hand off the design specifications to the Implementation sub-team for AWS infrastructure provisioning. | 12/01/2026 | 12/01/2026 | [AWS Security Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/security-pillar/welcome.html) |
| **4** | **Topic: Defining Traffic Assumptions for 100 MAU**<br>• *Traffic modeling:* Establish realistic traffic assumptions for 100 MAU: 8 sessions/user/month (800 sessions/month), 5 minutes/session on average (4,000 conversation minutes = 240,000 seconds), ~15 API requests/session (including 10 heartbeats every 30 seconds, totaling ~12,000 requests/month).<br>• *Data & token volume:* Estimate transcript + mistake JSON size (~5 KB/session), audio recordings (~1 MB/min -> ~4 GB/month), static Web UI (~5 MB), ~25 speech tokens/second (~3M input + ~3M output speech tokens/month), and ~1.2M input + ~0.8M output text tokens/month. | 12/02/2026 | 12/02/2026 | [Proposal Documentation](../../2-Proposal/) |
| **5** | **Topic: Cost Estimation on AWS Pricing Calculator & Bedrock Token Conversion**<br>• *Conversion method:* Because AWS Pricing Calculator does not yet list Nova 2.5 Sonic, I used Nova Lite pricing (USD 0.072/1M input and USD 0.288/1M output) as the conversion baseline for Speech (USD 3.7411 / 14.9643 per 1M tokens -> 155.88M converted tokens -> USD 56.12/month) and Text (USD 0.396 / 3.311 per 1M tokens -> 6.60M / 9.19M converted tokens -> USD 3.12/month).<br>• *Cost summary:* Entered all 13 service items in Tokyo (`ap-northeast-1`) and CloudFront WAF in US East (`us-east-1`), yielding **USD 76.50/month** (USD 918.00/12 months), with Bedrock at 77.4% and WAF at 20.9%; advised the Implementation sub-team on WAF configuration and cleanup to avoid unexpected charges. | 12/03/2026 | 12/03/2026 | [AWS Pricing Calculator Estimate](https://calculator.aws/#/estimate?id=77dce1f3537fc0b300520069348b2ce48b5f00ff) |
| **6** | **Topic: Writing UI User-Experience Test Scenarios & Supporting Implementation**<br>• *Test scenarios:* Prepare end-user test checklists on the web UI: Cognito sign-up/sign-in, loading topics, granting microphone access over HTTPS, two-way voice roleplay when speaking correctly and making intentional mistakes, `maxSeconds` countdown, concurrent-session error feedback, audio upload, and viewing mistake history.<br>• *Team support:* Answer questions from the Implementation sub-team regarding `VoiceSessions` logic, heartbeat `secondsUsed` tracking, and budget alerts. | 12/04/2026 | 12/04/2026 | [Proposal Documentation](../../2-Proposal/) |

### Week 9 Achievements:

* Finalized the 13-step data flow, DynamoDB/S3 storage schema, and multi-layered security controls with the Design sub-team and handed them off to the Implementation sub-team.
* Established a complete set of traffic assumptions for 100 MAU as the foundation for capacity and cost modeling.
* Completed the AWS Pricing Calculator cost estimate totaling **USD 76.50/month**, including a transparent token-conversion formula for Nova 2.5 Sonic's Speech and Text tiers.
* Prepared user-experience UI test scenarios ready for hands-on validation in Week 10.
