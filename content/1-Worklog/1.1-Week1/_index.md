---
title: "Week 1 Worklog"
date: 2026-10-10
weight: 1
chapter: false
pre: " <b> 1.1. </b> "
---

### Week 1 Objectives:

* Master fundamental Cloud Computing concepts, operational philosophy, and AWS Global Infrastructure.
* Proficiently create a real-world account, configure multi-layer identity security with AWS IAM & MFA, understand cost optimization methods with AWS Budgets, master the workflow with AWS Support, and adopt architectural self-assessment using the AWS Well-Architected Framework.


### Tasks to be carried out this week:
| Day | Task Content | Start Date | Completion Date | Reference Material |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Topic: Overview of Cloud Computing, The AWS Difference & Creating a Hands-on Account**<br>• **Knowledge:**<br>- Definition of Cloud Computing according to AWS: on-demand delivery of IT resources over the Internet with pay-as-you-go pricing.<br>- Core benefits: cost optimization, increased deployment speed, elastic scaling, and global expansion.<br>- Approach: hands-on learning with a real AWS Free Tier account.<br>• **Practice:**<br>- Register a personal AWS account, complete 5 **Explore AWS** tasks. | 10/05/2026 | 10/05/2026 | [Module 01-01](https://www.youtube.com/watch?v=HxYZAK1coOI), [Module 01-02](https://www.youtube.com/watch?v=IK59Zdd1poE), [Module 01-03](https://www.youtube.com/watch?v=HSzrWGqo3ME), [Module 01-Lab01-01](https://www.youtube.com/watch?v=waR5S_lljrk), [AWS Free Tier 2025](https://000001.awsstudygroup.com/) |
| **3** | **Topic: AWS Global Infrastructure, Management Tools & Root Account Security with MFA**<br>• **Knowledge:**<br>- AWS Global Infrastructure architecture: Data Centers, Availability Zones (AZ) designed with fault isolation, Regions consisting of at least 3 AZs connected via private low-latency backbone network.<br>- Region selection criteria: user geographic location (latency), new service availability, and pricing variations across regions.<br>- Edge Locations network: deploying Amazon CloudFront (CDN), AWS WAF (Layer 7 web application firewall), and Amazon Route 53 (DNS).<br>- Interactive toolsets: AWS Management Console, AWS CLI command line interface (using Access Key / Secret Access Key), and AWS SDK.<br>• **Practice:**<br>- Sign in to AWS Management Console using the Root account.<br>- Enable a Virtual MFA Device for the Root account via an Authenticator app.<br>- Understand the procedure for contacting AWS Support to resolve account suspension or activation issues (Account & Billing Activation). | 10/06/2026 | 10/06/2026 | [Module 01-04](https://www.youtube.com/watch?v=pjr5a-HYAjI), [Module 01-05](https://www.youtube.com/watch?v=2PQYqH_HkXw), [Module 01-Lab01-02](https://www.youtube.com/watch?v=1dG5xutGbr4), [Module 01-Lab01-04](https://www.youtube.com/watch?v=69iKhwI7k2Y) |
| **4** | **Topic: Identity Management, Access Control with AWS IAM & Access Key Management**<br>• **Knowledge:**<br>- Distinguish between all-powerful Root User and IAM Users with scoped permissions.<br>- AWS IAM access management model: IAM Users, IAM Groups, IAM Roles, and IAM Policies (attaching permissions, applying the Principle of Least Privilege).<br>- Credential authentication mechanism and credential security management.<br>• **Practice:**<br>- Create an IAM User Group named `admin-group` and attach `AdministratorAccess` policy.<br>- Create an IAM User named `admin-user`, enable Console access, and add to `admin-group`.<br>- Download credential file (.csv), verify IAM User login via dedicated Console Sign-in link with 12-digit Account ID.<br>- Generate an Access Key for AWS CLI, download credentials file; practice deactivating and safely deleting Access Keys in the management console. | 10/07/2026 | 10/07/2026 | [Module 01-05](https://www.youtube.com/watch?v=2PQYqH_HkXw), [Module 01-Lab01-03](https://www.youtube.com/watch?v=b9pK1oG534Q) |
| **5** | **Topic: Cost Optimization Strategies & Budget Management with Automated Alerts via AWS Budgets**<br>• **Knowledge:**<br>- Cost optimization principles on AWS: right-sizing resources, automated start/stop schedules for non-working hours, leveraging Serverless architectures.<br>- Compute pricing models: On-Demand (default), Reserved Instances (RI) and Savings Plans (long-term commitment), Spot Instances (utilizing spare capacity).<br>- Cost categorization by project/department using Cost Allocation Tags and budget estimation using AWS Pricing Calculator.<br>- 4 types of budgets in AWS Budgets: Cost Budget, Usage Budget, RI Budget, and Savings Plans Budget.<br>• **Practice:**<br>- Create a template-based Cost Budget, set alert thresholds and forecasts sent to personal email.<br>- Create a Custom Cost Budget with quarterly/monthly cycles and alert actions.<br>- Create a Usage Budget to monitor operating time.<br>- Perform Clean Up of created budgets to prevent unexpected charges or resource accumulation. | 10/08/2026 | 10/08/2026 | [Module 01-06](https://www.youtube.com/watch?v=IY61YlmXQe8), [Module 01-Lab07-01](https://www.youtube.com/watch?v=_a09nLVw6Sg), [Module 01-Lab07-02](https://www.youtube.com/watch?v=sd_KCcZOou0), [Module 01-Lab07-03](https://www.youtube.com/watch?v=kkcdRBRnxl4), [Module 01-Lab07-04](https://www.youtube.com/watch?v=aPQynt3CfYc), [Module 01-Lab07-05](https://www.youtube.com/watch?v=NoF8eEIEA6M), [Module 01-Lab07-06](https://www.youtube.com/watch?v=KeZi7eOLpOA) |
| **6** | **Topic: Working with AWS Support & Architectural Review with AWS Well-Architected Framework**<br>• **Knowledge:**<br>- 4 AWS Support plans: Basic (free), Developer, Business, Enterprise.<br>- 3 support case categories: Account and Billing, Service Limit Increase, and Technical Support.<br>- Severity levels and response times: General guidance (<24h), System impaired (<12h), Production system down (<1h), Business-critical system down (<15min).<br>- Supplementary study on AWS Well-Architected Framework: self-assessment tool with 100+ questions to review and improve architecture across pillars (Security, Cost Optimization, Operational Excellence, Reliability, Performance Efficiency).<br>• **Practice:**<br>- Access AWS Support Center, practice opening a Support Case for Account/Billing inquiries or service quota increase requests.<br>- Review and interpret recommendation reports from the architectural self-assessment tool to guide building standardized side projects. | 10/09/2026 | 10/09/2026 | [Module 01-06](https://www.youtube.com/watch?v=IY61YlmXQe8), [Module 01-07](https://www.youtube.com/watch?v=Hku7exDBURo), [Module 01-Lab09-01](https://www.youtube.com/watch?v=4FDcK0_kbfY), [Module 01-Lab09-02](https://www.youtube.com/watch?v=BAEh-_RzmNg), [Module 01-Lab09-03](https://www.youtube.com/watch?v=haafDPugAnE), [Module 01-Lab09-04](https://www.youtube.com/watch?v=ThJBaQ3DEBs) |


### Week 1 Achievements:

#### **Monday (10/05/2026):**
- **Grasped the core nature** of cloud computing as an on-demand IT resource delivery model over the Internet with flexible pay-as-you-go pricing.
- **Successfully registered and activated** a personal AWS account in a live environment, passed international credit/debit card verification, and understood the scope of the AWS Free Tier.

#### **Tuesday (10/06/2026):**
- **Mastered the layered structure** of AWS Global Infrastructure from physical Data Centers to Availability Zones (designed with fault isolation) and Regions (minimum 3 AZs connected via dedicated private networking).
- **Enabled and secured** the Root account by configuring Virtual MFA; thoroughly understood account support channels when facing verification issues.

#### **Wednesday (10/07/2026):**
- **Mastered identity governance principles** and access management with AWS IAM following the Principle of Least Privilege.
- **Successfully created** an IAM Group (`admin-group`) and an administrative delegate user (`admin-user`), minimizing the need for Root account sign-ins.
- **Mastered credential management workflow**: generating, downloading, activating, and revoking/deleting Access Keys / Secret Access Keys for secure AWS CLI operations.

#### **Thursday (10/08/2026):**
- **Mastered practical cost optimization techniques**: right-sizing resource capacity, automated resource start/stop schedules, adopting Serverless services, and flexibly combining On-Demand, Spot, Savings Plans, and Reserved Instances pricing models.
- **Successfully configured automated cost monitoring** using AWS Budgets via templates and custom rules.
- **Mastered the clean-up procedure** for created budgets after completing lab exercises to prevent unwanted charges or orphaned resources.

#### **Friday (10/09/2026):**
- **Clearly distinguished scope, cost, and response times** across 4 AWS Support plans: Basic, Developer, Business, and Enterprise; understood how to leverage AWS Trusted Advisor and Support API to improve operational efficiency.
- **Successfully practiced operations** on AWS Support Center: properly classifying case types (Account, Quota, Technical), selecting Severity levels, and opening support tickets accurately.
- **Studied and mastered the cloud architecture self-assessment methodology** using the 100+ questions of the AWS Well-Architected Framework, establishing a solid foundation for building standardized side projects aligned with AWS best practices.
