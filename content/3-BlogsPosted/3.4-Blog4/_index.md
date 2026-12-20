---
title: "Blog 4"
date: 2026-12-15
weight: 4
chapter: false
pre: " <b> 3.4. </b> "
---

# AWS Continuum - When AI Joins Code Security

**Author:** [Vo Le Khanh Duy](https://www.facebook.com/volekhanhduy/)

In the era of AI Coding Agents, software development speed is accelerating rapidly. On the flip side, AI also helps attackers discover and exploit vulnerabilities faster. So how can security keep pace with software development?

AWS Continuum is one of AWS's answers to this challenge.

### What is AWS Continuum?

![AWS Continuum](/images/3-BlogsPosted/post4.jpg)

AWS Continuum is an automated security service that applies AI to discover, prioritize, validate, and remediate security risks across the software lifecycle, from development to production operations.

Instead of merely detecting vulnerabilities and sending alerts, Continuum aims for a closed-loop security workflow:

`Discover -> Prioritize -> Validate -> Remediate`

Notably, these actions are executed based on the real-world context of the system and within the control boundaries defined by the enterprise.

### What Capabilities Does AWS Continuum Offer?

#### 1. Continuum for Code Vulnerabilities

More than a simple source code scanner, Continuum builds a Context Graph connecting source code with AWS resources, network paths, identity chains, dependencies, and runtime environment context.

Based on this graph, the service can:

* Detect vulnerabilities in source code.
* Validate exploitability in an isolated sandbox environment.
* Assess scope and business impact.
* Prioritize vulnerabilities that genuinely require action.
* Propose patches via Pull Requests for developers to review.

AWS also leverages multiple cybersecurity-focused Frontier AI Models and selects the right model for each task, rather than requiring customers to build and manage their own AI infrastructure.

#### 2. Continuum for Penetration Testing

The service uses specialized AI Agents to perform on-demand penetration testing, analyze application context, and construct multi-step attack scenarios.

Testing scope goes beyond the OWASP Top 10 to include business logic vulnerabilities.

Results provide proof of exploitability, reproduction steps, impact assessment, and remediation recommendations.

Interestingly, the tested application does not have to run on AWS; the service supports on-premises, hybrid cloud, and multicloud environments.

#### 3. Continuum for Software Supply Chain

Focuses on protecting the software supply chain by inspecting and blocking malicious open-source packages or packages containing known actively exploited vulnerabilities before they are installed.

AWS also provides runtime container images patched against high and critical vulnerabilities.

This capability is especially relevant as AI Coding Agents increasingly participate in selecting and installing dependencies.

#### 4. Continuum for Agents

Helps enterprises discover AI Agents running across AWS, Microsoft Azure, and Google Cloud, including Shadow Agents that have not been formally registered or governed.

Agents discovered on Amazon EKS can be onboarded into AWS Agent Registry for centralized management.

As enterprises deploy more AI Agents, knowing how many agents exist and who owns them becomes a critical part of AI Governance policies.

#### 5. Continuum for Threats

Focuses on detecting, investigating, and responding to active threats.

Continuum combines data from Amazon GuardDuty, enterprise telemetry, and Amazon threat intelligence to construct a comprehensive picture of an attack.

Initial response actions require human approval, allowing enterprises to determine the level of automation suited to their security policies.

### What Makes AWS Continuum Different?

Imagine your Security Scanner detects two vulnerabilities:

* Vulnerability A has Critical severity, but resides in an experimental app with no external access path.
* Vulnerability B has Medium severity, but can form an attack chain leading to the payment system or customer data.

Looking solely at severity scores, the Security team might prioritize Vulnerability A.

However, considering exploitability, network paths, access permissions, and real business impact, Vulnerability B must be addressed first.

That is the approach AWS Continuum pursues: shifting from managing vulnerability lists to managing actual risk.

### AWS Continuum Pricing

AWS applies a Pay-as-you-go model with no upfront fees or minimum commitments.

Pricing as of December 15, 2026:

* **Code Vulnerabilities:** Context fee starting at $200/month per 1 million lines of code for the first 10 million lines.
* **Penetration Testing:** $50/task-hour.

Note that a `task-hour` represents the total processing time of tasks rather than wall-clock duration from start to finish of a pentest session. Multiple tasks can run in parallel, making total task-hours higher than the user's wait time.

### References

* [AWS Continuum - Overview](https://aws.amazon.com/vi/continuum/)
* [AWS Continuum - Features](https://aws.amazon.com/continuum/features/)
* [AWS Continuum - Pricing](https://aws.amazon.com/continuum/pricing/)
* [AWS Continuum - FAQs](https://aws.amazon.com/continuum/faqs/)
* [AWS Continuum - User Guide](https://docs.aws.amazon.com/continuum/latest/userguide/what-is-continuum.html)
* [Original post on AWS Study Group](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2371936080238017)
