---
title: "Event 3"
date: 2026-12-14
weight: 3
chapter: false
pre: " <b> 4.3. </b> "
---


# Summary Report: “Meet Up: CLOUD MASTERY x FCAJ (12/12)”

&emsp;**Date & Time:** 09:00, December 12, 2026  
&emsp;**Location:** 26th Floor, Bitexco Tower, 02 Hai Trieu Street, Saigon Ward, Ho Chi Minh City  
&emsp;**Role:** Attendee

### Event Objectives

- Supplement practical knowledge and skills in cloud system operations (CloudOps).
- Present real-world enterprise challenges at an advanced level (level 300+ to 400).
- Help students build the right technical mindset to apply and work effectively when entering an enterprise environment.

### Speakers

- **Duy Khanh** - FCJ Admin
- **Phuc Khang** - FCAJ Member
- **Le Luc** - (LPC Co., Ltd)
- **Duy Khiem** - (Styl Solutions)
- **Do Hoang Hieu** - (LPC Co., Ltd)

### Key Highlights

#### From Secure Code to Safe Release (Duy Khanh)

- Provided an overview of the CloudOps role in managing infrastructure, costs, access control, security, and monitoring for multiple teams simultaneously.
- Applied the Shift-Left Security model using Snyk to scan for vulnerabilities in source code, dependencies, container images, and Infrastructure as Code (IaC) early in the lifecycle.
- Compared deployment strategies (Big Bang, Rolling, Blue/Green, Canary) and how to separate *deploy* from *release* using Feature Flags (LaunchDarkly) to quickly toggle features when issues occur.

#### Build, Heal, Break: The Journey Toward Autonomous Cloud Operations on AWS (Phuc Khang)

- **Build:** Built an Internal Developer Platform (with Backstage) so developers can self-provision standardized infrastructure (Golden Path) and use Ephemeral Environments for each Pull Request.
- **Break:** Applied Chaos Engineering with AWS Fault Injection Service (FIS) to proactively inject controlled faults and uncover system weaknesses before production.
- **Heal:** Established a self-healing incident loop (Detect – Decide – Act – Verify) using CloudWatch Alarms, EventBridge, Step Functions, and Lambda/SSM for automated rollbacks, combined with an orientation toward AIOps and human-in-the-loop AgenticOps.

#### VPC Peering & Transit Gateway: Connecting the Sky (Le Luc & Duy Khiem)

- Explained why enterprises and banks need to separate multiple AWS accounts to meet compliance requirements and isolate incidents.
- Presented how **VPC Peering** works, hardware-level encryption via Nitro Cards, and its limitations (non-transitive routing, hard to manage as the number of VPCs grows).
- Introduced **AWS Transit Gateway** as a central hub for managing route tables, centralizing NAT Gateways/Firewalls, and connecting to on-premises servers via Site-to-Site VPN or Direct Connect.

#### Collapse or Survive: When an Availability Zone (AZ) Goes Down (Do Hoang Hieu)

- Clarified key system design metrics including RTO, RPO, SLO, and the Static Stability capacity-redundancy principle (N / (N-1)) so systems do not depend on provisioning new resources during an outage.
- Analyzed real-world scenarios where a Multi-AZ architecture can still fail, such as misconfigured Health Checks or gray failures (the system reports healthy but does not function).
- Introduced how to test and isolate failures per Availability Zone using AWS Zonal Shift and FIS.

### Key Takeaways

- Distinguished between *deploy* and *release*, knowing how to choose suitable deployment strategies and use Feature Flags to reduce risk for users.
- Adopted the Infrastructure as a Product mindset, proactively testing for failures and automating remediation instead of handling incidents manually.
- Learned how to select networking solutions by scale: using VPC Peering for 2–3 VPCs to save costs, and switching to Transit Gateway when managing many VPCs or connecting with on-premises infrastructure.
- Recognized common blind spots when designing fault-tolerant systems, avoiding the assumption that using Multi-AZ alone guarantees zero downtime.

### Event Experience

- An interactive atmosphere ran throughout the talks with quick quiz questions and a raise-your-hand game guessing whether a system architecture would survive or collapse.
- The closing highlight was a team boss-battle game on a web quiz platform developed in-house by the organizing team.

#### Some event photos

![Meet Up: CLOUD MASTERY x FCAJ (12/12)](/images/4-EventParticipated/event3.jpg)
