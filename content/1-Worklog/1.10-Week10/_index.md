---
title: "Week 10 Worklog"
date: 2026-12-12
weight: 10
chapter: false
pre: " <b> 1.10. </b> "
---

### Week 10 Objectives:

* Act as an end user to perform hands-on testing on the **AI SpeakApp** web interface following the prepared scenarios and provide usability feedback to the Implementation sub-team.
* Author the assigned sections of the Proposal document: **Security and Cost Optimization**, **Evaluation Against the AWS Well-Architected Framework and Future Development**, and **Conclusion**.
* Collaborate with team members to cross-check consistency across the Proposal, Workshop Overview, and bilingual Vietnamese–English versions before submission.

### Tasks to be carried out this week:
| Day | Task | Start Date | Completion Date | Reference Material |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Topic: Core Web UI Flow Testing (As an End User)**<br>• *Interaction testing:* Access the application over HTTPS, test Cognito sign-up/sign-in, verify topic list rendering, and grant browser microphone permissions.<br>• *Conversation experience:* Practice live roleplay voice conversations with AI and intentionally make grammar or vocabulary mistakes to verify that the AI responds naturally to what was spoken and keeps the dialogue flowing. | 12/07/2026 | 12/07/2026 | [Workshop Overview](../../2-Proposal/) |
| **3** | **Topic: Edge-Case UI Testing & Sharing Feedback with the Implementation Sub-Team**<br>• *Edge cases & post-session flow:* Verify the `maxSeconds` countdown timer near session timeout, attempt opening a second session in another tab to test the one-session-per-user error handling, inspect transcript display, optional audio recording upload, and post-session mistake review.<br>• *Feedback loop:* Compile minor UX and status-message issues on the UI and discuss adjustments with the Implementation sub-team before finalizing. | 12/08/2026 | 12/08/2026 | [AI SpeakApp Proposal](../../2-Proposal/) |
| **4** | **Topic: Writing the Security and Cost Optimization Section in the Proposal**<br>• *System security:* Document six security layers across the architecture (Edge & access, Authentication & authorization, Voice Broker via STS, Usage quota controls, Data & audio-file security via Presigned URLs, Reliability/monitoring/cost).<br>• *Cost & optimization:* Present the 100-MAU Traffic Assumptions table, Estimated Deployment Cost table (USD 76.50/month), Amazon Bedrock Token Conversion table, and nine cost optimization strategies (S3 Lifecycle, WAF rule group tuning, disabling WAF in dev/test, concurrency limits, etc.). | 12/09/2026 | 12/09/2026 | [AWS Pricing Calculator Estimate](https://calculator.aws/#/estimate?id=77dce1f3537fc0b300520069348b2ce48b5f00ff) |
| **5** | **Topic: Writing the Well-Architected Evaluation, Future Development & Conclusion Sections**<br>• *Architecture evaluation:* Assess AI SpeakApp against all six pillars of the AWS Well-Architected Framework (Operational Excellence, Security, Reliability, Performance Efficiency, Cost Optimization, Sustainability).<br>• *Future work & conclusion:* Outline eight future enhancements, clearly state achievements and practical limitations (unmeasured actual Nova 2.5 Sonic tokens, potential voice-token billing if audio output is emitted during analysis, shared 20-session regional quota, fixed WAF costs at small scale), and write the overall Conclusion. | 12/10/2026 | 12/10/2026 | [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html) |
| **6** | **Topic: Cross-Reviewing the Full Proposal, Bilingual Sync & Finalizing Reports**<br>• *Content review:* Collaborate with the Design partner (responsible for Overview, Problem Analysis, and Architecture) and the Implementation sub-team to cross-check service names, cost figures, and workflows between the Proposal and Workshop documentation.<br>• *Final polish:* Fix phrasing and formatting issues and complete the English translation of my assigned sections before packaging the final report. | 12/11/2026 | 12/11/2026 | [AI SpeakApp Proposal](../../2-Proposal/) |

### Week 10 Achievements:

* Completed end-user UI testing across sign-in, two-way voice conversation, session quota controls, and post-session mistake review.
* Authored all assigned sections of the Proposal document: **Security and Cost Optimization**, **Evaluation Against the AWS Well-Architected Framework and Future Development**, and **Conclusion**.
* Collaborated effectively with the Design and Implementation sub-teams to align figures and finalize bilingual Vietnamese–English documentation on schedule for the 10-week internship.
