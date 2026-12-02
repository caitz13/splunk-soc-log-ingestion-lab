# SOC Analyst Practical Labs

A hands-on cybersecurity portfolio covering SIEM log ingestion, Windows endpoint monitoring, Linux system logging, operating-system auditing, cloud asset management and security-event investigation.

The repository contains three practical labs that demonstrate skills relevant to entry-level Security Operations Centre (SOC) roles and topics covered by CompTIA CySA+.

## Labs

| Lab | Focus | Main skills |
| --- | --- | --- |
| [Lab 1 – SIEM Log Ingestion](Lab-01-Log-Ingestion/README.md) | Centralise Windows and Linux telemetry in Splunk Enterprise | Splunk Universal Forwarder, Sysmon, Windows Event Logs, rsyslog, UDP/TCP forwarding and SPL |
| [Lab 2 – Operating System Concepts](Lab-02-OS-Concepts/README.md) | Generate and investigate operating-system security events | Windows Audit Policy, registry monitoring, process creation, Sysmon, Linux auditd and SPL |
| [Lab 3 – Cloud Asset Management](Lab-03-Cloud-Asset-Management/README.md) | Review a cloud asset inventory, identify poor asset management and prioritise security risks | Asset discovery concepts, risk assessment, asset classification, tagging, investigation prioritisation and remediation recommendations |

## Lab environments

### Labs 1 and 2 – Technical lab environment

The first two labs use virtual machines in Oracle VirtualBox:

- **SIEM:** Splunk Enterprise running in the lab environment.
- **Windows endpoint:** Windows 11 with Spl
