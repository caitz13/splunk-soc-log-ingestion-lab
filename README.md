# SOC Analyst Practical Labs

A hands-on cybersecurity portfolio covering SIEM log ingestion, Windows endpoint monitoring, Linux system logging, operating-system auditing, cloud asset management, identity and access management, cryptographic controls, sensitive data protection, and security-event investigation.

The repository contains six practical labs demonstrating skills relevant to entry-level Security Operations Centre (SOC) roles and topics covered by CompTIA CySA+.

## Labs

| **Lab** | **Focus** | **Main skills** |
|---|---|---|
| [Lab 1 – SIEM Log Ingestion](https://github.com/caitz13/splunk-soc-log-ingestion-lab/blob/main/Lab-01-Log-Ingestion/README.md) | Centralise Windows and Linux telemetry in Splunk Enterprise | Splunk Universal Forwarder, Sysmon, Windows Event Logs, rsyslog, UDP/TCP forwarding and SPL |
| [Lab 2 – Operating System Concepts](https://github.com/caitz13/splunk-soc-log-ingestion-lab/blob/main/Lab-02-OS-Concepts/README.md) | Generate and investigate operating-system security events | Windows Audit Policy, registry monitoring, process creation, Sysmon, Linux auditd and SPL |
| [Lab 3 – Cloud Asset Management](https://github.com/caitz13/splunk-soc-log-ingestion-lab/blob/main/Lab-03-Cloud-Asset-Management/README.md) | Review a cloud asset inventory, identify poor asset management and prioritise security risks | Asset discovery concepts, risk assessment, asset classification, tagging, investigation prioritisation and remediation recommendations |
| [Lab 4 – Identity and Access Management](https://github.com/caitz13/splunk-soc-log-ingestion-lab/blob/main/Lab-04-Identity-and-Access-Management/README.md) | Configure and test user authentication, access permissions, activity auditing and multi-factor authentication | Linux user and group management, SSH authentication, file permissions, sudo privileges, auditd, PAM and Google Authenticator MFA |
| [Lab 5 – Encryption, Hashing and PKI](https://github.com/caitz13/splunk-soc-log-ingestion-lab/blob/main/Lab-05-Encryption-Hashing-PKI/README.md) | Explore file integrity, encryption at rest, digital certificates and HTTPS communication | SHA-256, MD5, OpenSSL, AES-256-CBC, RSA, X.509 certificates, Windows Certificate Manager, Apache2 and SSL/TLS |
| [Lab 6 – Sensitive Data Protection](Lab-06-Sensitive-Data-Protection/README.md) | Understand how organisations identify, monitor and protect sensitive information against unauthorised access, transmission and exposure | Data Loss Prevention (DLP), Personally Identifiable Information (PII), Cardholder Data (CHD), Sensitive Authentication Data (SAD), data protection and regulatory frameworks |

## Lab environments

### Labs 1 and 2 – Technical lab environment

The first two labs use virtual machines in Oracle VirtualBox:

- **SIEM:** Splunk Enterprise running in the lab environment.
- **Windows endpoint:** Windows 11 with Splunk Universal Forwarder and Sysmon.
- **Linux endpoint:** Ubuntu Server with Linux logging and auditd tools.
- **Virtualisation:** Oracle VirtualBox.

### Lab 3 – Cloud asset management

This lab focuses on reviewing a cloud asset inventory and applying security asset-management concepts, risk assessment and remediation prioritisation.

### Lab 4 – Identity and Access Management

This lab uses virtual machines in Oracle VirtualBox to demonstrate authentication, authorisation, accounting and multi-factor authentication:

- **Linux server:** Ubuntu Server 26.04.1 LTS, used for user management, SSH authentication, access control and security auditing.
- **Windows workstation:** Windows 11, used to connect to the Ubuntu server and test SSH authentication.
- **Authentication:** OpenSSH and Linux user accounts.
- **Authorisation:** Linux file ownership, permissions and sudo privileges.
- **Accounting:** auditd for monitoring and recording access to protected resources.
- **Multi-factor authentication:** Google Authenticator integrated with SSH through PAM.
- **Virtualisation:** Oracle VirtualBox.

### Lab 5 – Encryption, Hashing and PKI

This lab uses two virtual machines in Oracle VirtualBox to explore cryptographic fundamentals, data protection and secure web communication.

- **Linux server:** Ubuntu Server, used for file hashing, OpenSSL encryption and decryption, certificate generation and Apache HTTPS configuration.
- **Windows workstation:** Windows 11, used to import the certificate into the Trusted Root Certification Authorities store and test HTTPS access.
- **Hashing:** SHA-256 and MD5 for file integrity verification.
- **Encryption:** OpenSSL and AES-256-CBC for file encryption and decryption.
- **Public Key Infrastructure:** RSA private key generation and self-signed X.509 certificates.
- **Web security:** Apache2 HTTPS configuration and SSL/TLS.
- **Certificate management:** Windows Certificate Manager.
- **Virtualisation:** Oracle VirtualBox.

### Lab 6 – Sensitive Data Protection

This lab explores the concepts and technologies organisations use to identify and protect sensitive information and prevent data loss.

- **Data Loss Prevention:** DLP systems and their role in detecting and preventing unauthorised access, transmission or exposure of sensitive information.
- **Personally Identifiable Information:** PII, including names, addresses, phone numbers, identity information and dates of birth.
- **Cardholder Data:** CHD, including primary account numbers, cardholder names and expiration dates.
- **Sensitive Authentication Data:** SAD, including magnetic stripe data, CVV values and PINs.
- **Data protection:** Protecting sensitive information both at rest and in transit.
- **Regulatory frameworks:** GDPR, CCPA, HIPAA and PCI DSS, and their relevance to personal, health and payment card information.

## Learning Resource and Instructor Acknowledgement

This practical portfolio forms part of my ongoing studies through the [**CompTIA CySA+ CS0-004 – Prepare for the CySA+ CS0-004 Exam Through Real-World SOC Exercises**](https://www.udemy.com/course/cysa-cs0-004-complete-cybersecurity-analyst-course/) course on Udemy.

The exercises are completed in my own virtual lab environment as part of my cybersecurity training and preparation for a career in Security Operations (SOC).

**Course instructors:**

- [**Mike Sterrett**](https://www.udemy.com/user/mike-sterrett-2/) – Cyber Threat Professional, specialising in Digital Forensics and Incident Response (DFIR) and Cyber Threat Intelligence (CTI).
- [**Josh G**](https://www.udemy.com/user/josh-5966/) – Cybersecurity professional and professor.

I would like to acknowledge and thank both instructors for their teaching and practical learning resources. Special thanks to Mike Sterrett for taking the time to respond to my question and clarify that I could showcase my practical lab work in my public GitHub portfolio.

The lab write-ups, practical implementations, screenshots, observations and results presented in this repository document my own learning and work in my virtual lab environment. The Udemy course is acknowledged as the learning resource that guided my studies.

**Course:** [Prepare for the CySA+ CS0-004 Exam Through Real-World SOC Exercises – Udemy](https://www.udemy.com/course/cysa-cs0-004-complete-cybersecurity-analyst-course/)
