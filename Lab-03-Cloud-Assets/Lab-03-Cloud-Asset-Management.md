# Lab 3 – Managing Cloud Assets

## Lab Overview

In this exercise, I acted as a SOC analyst reviewing a cloud asset inventory. The aim was to identify unmanaged or forgotten resources, assess their security risks, decide which assets needed investigation first, and recommend actions to improve the organisation's cloud security.

This was an asset-inventory analysis exercise rather than a cloud deployment lab. I used the information supplied in the inventory to make risk decisions and explain what I would investigate as a SOC analyst.

## Learning Objectives

- Identify cloud assets and understand their purpose.
- Classify assets according to their business importance.
- Identify incomplete metadata and poor asset management.
- Recognise warning signs such as unknown ownership, public exposure and long periods of inactivity.
- Prioritise assets for investigation based on risk.
- Recommend practical remediation actions.
- Understand how asset discovery and automation can support SOC operations.

## Scenario

The organisation exported its cloud asset inventory from a Cloud Asset Management platform. Management asked the SOC team to review the inventory for security concerns before the quarterly audit.

The task was to identify which assets presented the greatest risk, explain why, and recommend what should be investigated or improved.

## Asset Inventory

| Asset ID | Asset Type | Environment | Owner | Internet Facing | Last Activity | Tags Complete | Notes |
|---|---|---|---|---|---|---|---|
| VM-101 | Virtual Machine | Production | Finance | Yes | Today | Yes | Payroll Server |
| VM-204 | Virtual Machine | Development | Unknown | Yes | 210 Days Ago | No | Test Server |
| ST-001 | Storage Bucket | Production | Marketing | Public | Yesterday | Yes | Website Images |
| ST-008 | Storage Bucket | Unknown | Unknown | Public | 410 Days Ago | No | Unknown Contents |
| DB-009 | SQL Database | Production | Finance | No | Today | Yes | Customer Database |
| IAM-Admin2 | IAM Account | Production | Unknown | N/A | 325 Days Ago | No | Administrator |
| APP-031 | Serverless Function | Production | Sales | No | Today | Yes | Order Processing |
| VM-315 | Virtual Machine | Testing | Engineering | Yes | 180 Days Ago | Partial | Temporary Project |
| CONT-001 | Kubernetes Cluster | Production | Platform Team | No | Today | Yes | E-commerce Platform |
| SNAP-022 | VM Snapshot | Unknown | Unknown | N/A | 540 Days Ago | No | Contains Production Backup |

---

## Part 1 – Identify High-Risk Assets

I reviewed each asset and assigned a risk level based on its exposure, ownership information, business purpose, completeness of its tags and last recorded activity.

### VM-101

**Risk Level: High Risk**

Although the tags are complete and the owner is known, this is an internet-facing production Finance server that handles payroll information. If it is compromised, employee information and business operations could be affected. Its internet exposure increases the attack surface, so its access and network controls should be reviewed.

### VM-204

**Risk Level: High Risk**

The tags are incomplete and the owner is unknown, which makes it harder to establish who is responsible for the server. It is a publicly accessible test server and has had no recorded activity for 210 days. It could have been forgotten or left without necessary maintenance and security updates. Its purpose, contents and current security condition need to be checked.

### ST-001

**Risk Level: Medium Risk**

The storage bucket has complete tags, a known owner and recent activity. However, it is publicly accessible. Because it is used for website images, public access may be intentional, but the SOC should verify that only the intended information is available and that unauthorised users cannot upload or modify files.

### ST-008

**Risk Level: Critical Risk**

The owner, environment and contents of this publicly accessible storage bucket are unknown, and its tags are incomplete. It has had no recorded activity for 410 days. The bucket could contain sensitive information, and the lack of ownership and purpose information makes it difficult to determine who is responsible for it or whether its public access is authorised. It should be investigated urgently.

### DB-009

**Risk Level: Medium Risk**

The database belongs to Finance, has complete tags and was active today. It is also not directly internet-facing, which reduces its exposure. However, it is a production customer database and could contain sensitive customer information. It could still be compromised through a connected application or an authorised account, so its access permissions and security controls should be reviewed.

### IAM-Admin2

**Risk Level: Critical Risk**

This may be an orphaned administrator identity because its owner is unknown, its tags are incomplete and it has had no recorded activity for 325 days. An attacker who gains control of an administrator account could potentially access sensitive information, create accounts or change security settings. Its ownership, permissions, login activity and credentials need urgent investigation.

### APP-031

**Risk Level: Low Risk**

The serverless function has complete tags, a known owner, recent activity and is not directly internet-facing. These are positive indicators. However, its permissions, dependencies and event triggers should still be checked because serverless functions can also have security weaknesses.

### VM-315

**Risk Level: High Risk**

This testing server is publicly accessible, has only partially completed tags and has had no recorded activity for 180 days. It was created for a temporary project and may have been forgotten after the project ended. It could be running outdated software or unnecessary services, so its ownership, purpose, exposure and patch status should be investigated.

### CONT-001

**Risk Level: Medium Risk**

The Kubernetes cluster has complete tags, a known owner, recent activity and is not directly internet-facing. However, it supports the production e-commerce platform. Kubernetes clusters manage multiple containers and applications, so a security issue in the cluster could affect several workloads. Its access controls, network policies and workloads should be reviewed.

### SNAP-022

**Risk Level: Critical Risk**

This snapshot contains a production backup, but its owner and environment are unknown and its tags are incomplete. It has had no recorded activity for 540 days. The backup could contain sensitive information such as customer or employee data, application files, code or system configuration. Its access permissions, encryption, ownership and retention requirements need urgent investigation.

---

## Part 2 – Find Poor Asset Management

I identified the following assets as showing signs of poor cloud asset management.

### VM-101

**Issue:** Public exposure.

The payroll server is internet-facing even though it supports a production Finance function. Its external exposure should be reviewed and restricted to the access that is genuinely required.

### VM-204

**Issues:** Unknown owner, incomplete tags, public exposure and a long period of inactivity.

The server has had no recorded activity for 210 days. It may have been forgotten or left without proper maintenance. Its owner and purpose need to be established.

### ST-001

**Issue:** Public exposure.

The bucket is used for website images, so public access may be required. However, that access must be checked to make sure it is intentional and limited to the information meant to be public.

### ST-008

**Issues:** Unknown owner, unknown environment, incomplete tags, unknown purpose and contents, public exposure and a long period of inactivity.

The bucket has had no recorded activity for 410 days. Because its contents and ownership are unknown, the organisation cannot easily determine the impact of exposure or who should be responsible for fixing it.

### IAM-Admin2

**Issues:** Unknown owner, incomplete tags, administrator privileges and a long period of inactivity.

The account has had no recorded activity for 325 days. It may be an orphaned identity that still has powerful permissions. The inventory lists internet exposure as N/A, so its public accessibility should not be assumed; its login methods, credentials and access policies should be checked instead.

### VM-315

**Issues:** Partial tags, public exposure, a long period of inactivity and a temporary project purpose.

The server has had no recorded activity for 180 days. Since it was created for a temporary project, it may no longer be needed. Its owner and continued business requirement should be confirmed.

### SNAP-022

**Issues:** Unknown owner, unknown environment, incomplete tags, an old production backup and a long period of inactivity.

The snapshot has had no recorded activity for 540 days. Its internet-facing status is listed as N/A, so public exposure cannot be concluded from this inventory. Its access permissions, ownership and backup-retention requirements should be reviewed.

---

## Part 3 – Prioritise Investigation

If I could investigate only three assets today, I would prioritise SNAP-022, IAM-Admin2 and ST-008 because they have the most serious combination of unknown ownership or purpose, long periods without recorded activity, sensitive potential access and incomplete metadata.

### SNAP-022

This asset concerns me the most because it contains a production backup that could include sensitive employee information, customer data, application data, code or configuration files. This information could be valuable to attackers. The snapshot has had no recorded activity for 540 days, and its owner and environment are unknown. I would investigate who owns it, what information it contains, who can access it, whether it is encrypted and whether it still needs to be retained.

### IAM-Admin2

This may be an orphaned administrator account because we do not know who owns it and it has had no recorded activity for 325 days. The missing ownership information makes it difficult to confirm whether the account is still required. Because it has administrator permissions, an attacker who gains control of it could access sensitive resources or make significant changes to the cloud environment. I would check its login history, permissions, access keys, MFA status and business purpose.

### ST-008

This storage bucket concerns me because it is publicly accessible, but we do not know its owner, environment or contents. It has had no recorded activity for 410 days and its tags are incomplete. It could contain sensitive information that is exposed to unauthorised users. I would investigate its contents and permissions, identify the owner and restrict public access if it is not required.

---

## Part 4 – Recommend Actions

### High-Risk Assets

**Asset ID: VM-101**  
**Recommended Action:** Move the payroll server to a private network.

**Asset ID: VM-204**  
**Recommended Action:** Verify ownership, complete the missing tags and move the server to a private network.

**Asset ID: VM-315**  
**Recommended Action:** Move the server to a private network and patch the operating system.

### Critical-Risk Assets

**Asset ID: ST-008**  
**Recommended Action:** Remove public access, complete all missing tags, verify ownership and delete the resource if it is no longer required.

**Asset ID: IAM-Admin2**  
**Recommended Action:** Delete the administrator account if it is no longer required.

**Asset ID: SNAP-022**  
**Recommended Action:** Complete all missing tags and archive the production backup.

---

## Part 5 – Asset Classification

I classified each asset according to its role and business importance, using the categories provided in the exercise.

| Asset ID | Classification |
|---|---|
| VM-101 | Production Critical |
| VM-204 | Development |
| ST-001 | Business Critical |
| ST-008 | Unknown |
| DB-009 | Production Critical |
| IAM-Admin2 | Internal |
| APP-031 | Production Critical |
| VM-315 | Testing |
| CONT-001 | Production Critical |
| SNAP-022 | Business Critical |

**Classification and risk are different.** Classification describes the asset's role or business importance. Risk describes how concerning its security situation is. For example, VM-204 is classified as Development but was assessed as High Risk because it is publicly accessible, has incomplete tags and has had no recorded activity for a long time.

---

## Part 6 – Reflection Questions

### 1. Which asset concerned you the most?

SNAP-022 concerned me the most because it contains a production backup that could hold sensitive information, while its tags are incomplete. We do not know who owns it, which environment it belongs to or who can access it. A production backup could contain databases, application files and code, user information or system configuration settings. If an attacker gained access to this information, it could cause serious harm to the organisation.

### 2. Which missing tag would have helped your investigation the most?

The **Owner** tag would have helped me the most because it identifies who is responsible for the resource. During an active security incident, knowing the owner helps the SOC analyst contact the right person quickly to confirm the asset's purpose and support the investigation.

### 3. Why are unknown owners considered a security risk?

Without a known owner, the SOC analyst may not know who to contact when an issue occurs. This creates gaps in governance, accountability and incident response. There may also be nobody clearly responsible for monitoring, maintaining, patching or responding to security problems involving that asset or account.

### 4. Why are inactive cloud resources dangerous?

Inactive cloud resources can be dangerous because they may be forgotten and left without proper maintenance. They could still contain sensitive information, such as application data, employee records or configuration files. If nobody is checking whether they are still needed or securely configured, they can become overlooked entry points and create blind spots for security teams.

### 5. Why is continuous discovery more effective than maintaining a spreadsheet?

A manual spreadsheet can become outdated, is prone to human error, takes time to maintain and becomes difficult to manage as the cloud environment grows. Cloud environments change constantly: new resources are created, existing resources change permissions or configurations, and old resources are removed. Continuous discovery can detect and record these changes more regularly, helping the organisation maintain a more accurate asset inventory and reduce blind spots.

### 6. Which risks could automation have detected?

Automation could help detect suspicious activity, unauthorised access, unusual behaviour, unapproved network or system changes, known vulnerabilities and unpatched systems. In this asset-management exercise, it could also help identify newly created or forgotten resources, missing tags, unknown owners, public exposure, long periods of inactivity and potentially risky account permissions. These alerts would help the SOC analyst identify issues sooner and decide which ones need investigation.

---

## Key Takeaways

This exercise helped me understand that cloud asset management is not only about keeping a list of resources. It is also about knowing what each asset does, who is responsible for it, how important it is to the business and whether it is properly protected.

I learned that complete tags do not automatically make an asset secure, and that an inactive resource is not necessarily unmonitored. These details must be verified during an investigation. I also learned that unknown ownership, public exposure, privileged accounts and forgotten backups can create serious security risks.

As a SOC analyst, I would use asset information to understand alerts, identify business impact, prioritise investigations and recommend appropriate remediation actions.

**Lab focus:** Cloud asset discovery, inventory review, risk assessment, asset classification, tagging concepts and SOC investigation prioritisation.
