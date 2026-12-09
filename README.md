# SOC Analyst Practical Labs

A hands-on cybersecurity portfolio covering SIEM log ingestion, Windows endpoint monitoring, Linux system logging, operating-system auditing, cloud asset management, identity and access management, and security-event investigation.

The repository contains four practical labs that demonstrate skills relevant to entry-level Security Operations Centre (SOC) roles and topics covered by CompTIA CySA+.

## Labs

| Lab | Focus | Main skills |
| --- | --- | --- |
| [Lab 1 – SIEM Log Ingestion](Lab-01-Log-Ingestion/README.md) | Centralise Windows and Linux telemetry in Splunk Enterprise | Splunk Universal Forwarder, Sysmon, Windows Event Logs, rsyslog, UDP/TCP forwarding and SPL |
| [Lab 2 – Operating System Concepts](Lab-02-OS-Concepts/README.md) | Generate and investigate operating-system security events | Windows Audit Policy, registry monitoring, process creation, Sysmon, Linux auditd and SPL |
| [Lab 3 – Cloud Asset Management](Lab-03-Cloud-Asset-Management/README.md) | Review a cloud asset inventory, identify poor asset management and prioritise security risks | Asset discovery concepts, risk assessment, asset classification, tagging, investigation prioritisation and remediation recommendations |
| [Lab 4 – Identity and Access Management](Lab-04-Identity-and-Access-Management/README.md) | Configure and test user authentication, access permissions, activity auditing and multi-factor authentication | Linux user and group management, SSH authentication, file permissions, sudo privileges, auditd, PAM and Google Authenticator MFA |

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

## Learning Resource

This practical lab forms part of my ongoing studies through the **CompTIA CySA+ CS0-004 – Prepare for the CySA+ CS0-004 Exam Through Real-World SOC Exercises** course on Udemy.

The exercises are completed in my own virtual lab environment as part of my cybersecurity training and preparation for a career in Security Operations (SOC).
