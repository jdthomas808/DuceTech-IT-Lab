
# DuceTech | Enterprise IT Support & Systems Administration

**Ja'Darrius Thomas | CompTIA Security+ Certified | Atlanta, GA**

## Professional Overview

IT support professional with government-contractor automation support experience and hands-on enterprise infrastructure training in Windows Server, Active Directory, Microsoft 365, endpoint administration, networking, and PowerShell automation.

DuceTech is my independent technical portfolio demonstrating practical system administration, structured troubleshooting, identity and access management, and enterprise IT support.

My approach emphasizes root cause analysis, reliable technical execution, security-conscious administration, and clear documentation.

## Certifications & Education

- **CompTIA Security+ (SY0-701)** — July 2026
- **Google Cybersecurity Professional Certificate** — August 2025
- **Tuskegee University** — Computer Science, Information Systems concentration | 92 completed credit hours

## Project Highlights

| Metric | Result |
|---|---:|
| Active Directory employee accounts | 50 |
| PowerShell-automated account creations | 47 |
| Business departments | 5 |
| Departmental security groups | 10 |
| Secured departmental network shares | 5 |
| DHCP address pool capacity | 101 |
| Custom Group Policy Objects | 4 |
| Hands-on IT support case studies | 6 |
| Documented service desk scenarios | 10 |

## Explore the Portfolio

| Project | Technical Focus | Documentation |
|---|---|---|
| Enterprise Infrastructure | Windows Server 2025, Active Directory, DNS, DHCP, GPO | [Explore Infrastructure](Enterprise-Infrastructure-Lab/) |
| IT Support | Windows troubleshooting, printers, applications, networking, NTFS | [Explore IT Support](IT-Support/) |
| Service Desk Operations | Incident triage, account support, deployment workflows, escalation | [Explore Service Desk](IT-Support/ServiceDesk-Simulations/) |
| Microsoft 365 Support | Outlook, email delivery and client troubleshooting | [Explore Microsoft 365](Microsoft-365-Support-Lab/Phase-07-Outlook-Support/) |
| Cybersecurity | Windows event analysis and network investigation | [Explore security foundations](Phase-03-Network-Security/) |

## Featured Enterprise Infrastructure Projects

### 01 — Windows Server, Active Directory & DNS

Deployed Windows Server 2025 in VMware Workstation, established an Active Directory domain, configured internal DNS, and validated domain controller health.

[View Project Documentation](Enterprise-Infrastructure-Lab/Phase-01-Server-AD-DNS/)

### 02 — Windows 11 Workstation Administration

Integrated a Windows 11 workstation into the domain and verified centralized authentication, computer registration, and employee profile initialization.

[View Project Documentation](Enterprise-Infrastructure-Lab/Phase-02-Workstation-Domain-Join/)

### 03 — PowerShell Automation & Employee Provisioning

Built an organizational unit structure supporting 50 employee accounts across five departments. Automated 47 account creations using PowerShell and CSV-based provisioning.

- [Project Documentation](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/)
- [PowerShell Provisioning Script](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Scripts/New-Employees.ps1)
- [Employee CSV Dataset](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Scripts/Employees.csv)

### 04 — Identity & Access Management

Implemented ten departmental security groups, AGDLP group nesting, NTFS permissions, and five secured SMB network shares.

Verified authorized access and blocked unauthorized departmental access through representative employee testing.

[View Project Documentation](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/)

### 05 — DHCP Administration & Network Recovery

Deployed a DHCP scope supporting 101 addresses, configured workstation reservations, reproduced a controlled DHCP outage, diagnosed APIPA addressing, and restored network connectivity.

[View Project Documentation](Enterprise-Infrastructure-Lab/Phase-05-DHCP/)

### 06 — Group Policy & Endpoint Security

Configured three custom Group Policy Objects supporting:

- Department-specific Control Panel restrictions
- Workstation removable storage restrictions
- Automatic workstation locking after five minutes of inactivity

Diagnosed and resolved a disabled GPO link using Group Policy Management, gpupdate, and gpresult.

Also performed remote Active Directory password administration through RSAT.

[View Project Documentation](Enterprise-Infrastructure-Lab/Phase-06-Group-Policy/)

### 07 — Microsoft 365 & Outlook Support

Validated Outlook web and desktop email functionality using a dedicated test mailbox. Separate Microsoft 365 tenant sign-in practice is not presented as Exchange Online administration.

Investigated email delivery issues, offline client behavior, Outbox messages, and synchronization concerns using structured troubleshooting and functional verification.

[View Project Documentation](Microsoft-365-Support-Lab/Phase-07-Outlook-Support/)

### 08 — PowerShell Administration & Automation

Developed and executed reusable PowerShell automation to audit 50 Active Directory employee accounts across five departments and export structured CSV reports.

Performed account and permission auditing, Windows service recovery, workstation diagnostics, event log analysis, and VMware virtual disk recovery.

- [Project Documentation](Enterprise-Infrastructure-Lab/Phase-08-PowerShell-Administration/)
- [Employee Account Audit Script](Enterprise-Infrastructure-Lab/Phase-08-PowerShell-Administration/Scripts/Get-EmployeeAccountAudit.ps1)

### 09 — File Sharing & Permissions Reinforcement

Investigated SMB versus NTFS access, departmental transfers, Group Policy drive mapping, and excessive security group assignments. Restored network and domain trust after an unplanned lab outage and verified least-privilege resource access using a standard employee account.

[View Project Documentation](Enterprise-Infrastructure-Lab/Phase-09-File-Sharing-Permissions/)

## Enterprise Infrastructure Architecture

```mermaid
flowchart TD
    A["VMware Workstation"] --> B["DuceTech Virtual Network"]
    B --> C["DT-DC01 | Windows Server 2025"]
    B --> D["DT-WS01 | Windows 11"]
    C --> E["Active Directory"]
    C --> F["DNS and DHCP"]
    C --> G["Group Policy"]
    C --> H["Departmental File Shares"]
    E --> I["50 Employee Accounts"]
    I --> J["5 Business Departments"]
    G --> D
    F --> D
    H --> D
```

| Infrastructure Component | Configuration |
|---|---|
| Active Directory domain | ducetech.test |
| Domain controller | DT-DC01 |
| Domain workstation | DT-WS01 |
| Internal network | 192.168.50.0/24 |
| Domain controller address | 192.168.50.10 |
| Workstation reserved address | 192.168.50.100 |
| Virtualization | VMware Workstation |

## Featured Troubleshooting & Recovery

| Incident | Investigation & Resolution |
|---|---|
| Virtual disk corruption | Repaired VMware virtual disk corruption and restored domain controller functionality |
| DHCP service outage | Diagnosed APIPA addressing, restored DHCP services, and verified connectivity |
| Group Policy delivery failure | Identified a disabled GPO link and restored departmental policy enforcement |
| Workstation performance degradation | Identified external storage contention and memory pressure; migrated approximately 153 GiB of VM data to internal NVMe storage |
| Post-migration connectivity | Restored DHCP addressing, DNS resolution, domain discovery, and SYSVOL access |
| Employee authentication issue | Performed remote Active Directory password administration and verified successful authentication |
| Outlook email delivery | Investigated client connectivity and offline behavior, then verified email functionality |

## Technical Competencies

| Category | Technologies & Skills |
|---|---|
| Operating Systems | Windows 10/11, Windows Server 2025 |
| Desktop Support | Hardware and software troubleshooting, printers, applications, remote support |
| Identity & Access | Active Directory, ADUC, RSAT, account provisioning, security groups, Group Policy |
| Microsoft 365 | Outlook configuration and email troubleshooting |
| Networking | TCP/IP, DNS, DHCP, VPN troubleshooting concepts, APIPA |
| Automation | PowerShell, CSV provisioning, Command Prompt, Robocopy |
| Resource Security | NTFS permissions, SMB shares, AGDLP, least privilege |
| Virtualization | VMware Workstation, virtual networking, VM recovery and migration |
| Service Desk | Incident triage, troubleshooting, documentation, escalation and asset management exercises |
| Security | Endpoint restrictions, authentication, Windows event analysis |

### Additional Technology Familiarity

Microsoft Entra ID, Microsoft Intune, OneDrive, SharePoint, ServiceNow, Jira, and enterprise endpoint management concepts.

Additional familiarity is distinguished from completed hands-on implementation.

## Professional Development

DuceTech is an actively developing portfolio focused on enterprise IT support, systems administration, Microsoft 365, endpoint management, and infrastructure troubleshooting.

Technical implementation for the featured projects has been performed in independent lab environments. Individual project documentation identifies completed tests, training exercises, limitations, and pending validation.

This portfolio supplements my professional experience and certifications; it does not represent production employment or administration of live enterprise customer environments.

---

**Ja'Darrius Thomas**

CompTIA Security+ Certified | IT Support | Systems Administration

[GitHub Profile](https://github.com/jdthomas808)
