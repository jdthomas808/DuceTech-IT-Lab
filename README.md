
# 🛡️ DuceTech | Enterprise IT Support & Security Operations

### Hands-On IT Support • Service Desk Operations • Cybersecurity

Welcome to **DuceTech-IT-Lab**, my independent technical training and professional development portfolio.

This repository documents practical exercises in Windows desktop support, enterprise service desk operations, system administration, networking, identity and access management, and cybersecurity.

My objective is to bridge the gap between technical certifications and real-world IT responsibilities by developing hands-on troubleshooting skills, documenting technical procedures, and strengthening my understanding of enterprise environments.

The portfolio is organized into four primary areas:

1. **Enterprise IT Support** — Hands-on Windows troubleshooting and system administration.
2. **Service Desk Simulations** — Structured end-user support scenarios and enterprise IT workflows.
3. **Enterprise Infrastructure Lab** — Windows Server administration, Active Directory, DNS, and enterprise network deployment.
4. **Security Operations** — Windows security investigations, network analysis, and SOC development.

All work is performed in independent lab or training environments and is not represented as production employment experience.

---

## 📂 Explore the Portfolio

| Portfolio Section | Description | Documentation |
|---|---|---|
| 🖥️ Enterprise IT Support | Six hands-on Windows troubleshooting case studies | [View IT Support](IT-Support/README.md) |
| 🎧 Service Desk Simulations | Ten documented enterprise service desk training scenarios | [View Simulations](IT-Support/ServiceDesk-Simulations/README.md) |
| 🏢 Enterprise Infrastructure Lab | Windows Server 2025, Active Directory, DNS, and infrastructure troubleshooting | [View Infrastructure Lab](Enterprise-Infrastructure-Lab/Phase-01-Server-AD-DNS/README.md) |
| 🔐 Security Operations | Windows event analysis, network investigation, and SOC lab development | [View SOC Roadmap](#-04--security-operations--soc-home-lab) |
---


## ⭐ Featured Enterprise IT Projects

Explore my hands-on infrastructure, identity management, automation, and troubleshooting projects.

| Project | Technologies | Key Accomplishment |
|---|---|---|
| [Windows Server & Active Directory](Enterprise-Infrastructure-Lab/Phase-01-Server-AD-DNS/README.md) | Windows Server 2025, AD DS, DNS, VMware | Deployed and validated a functional enterprise domain controller |
| [Windows 11 Domain Integration](Enterprise-Infrastructure-Lab/Phase-02-Workstation-Domain-Join/README.md) | Windows 11, Active Directory, DNS | Joined a workstation to the domain and verified centralized authentication |
| [Automated Employee Provisioning](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/README.md) | PowerShell, CSV, ADUC, Active Directory | Provisioned 50 employee accounts across five departments, including 47 automated creations |
| [Infrastructure Incident Recovery](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Troubleshooting.md) | VMware, PowerShell, DCDiag | Repaired a corrupted virtual disk and restored domain controller functionality |
| [Enterprise Access Management](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/README.md) | Active Directory, AGDLP, NTFS, SMB | Implemented departmental resource authorization for 50 employee accounts |
| [Security Configuration Troubleshooting](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/Troubleshooting.md) | PowerShell, Security Groups, Access Tokens | Corrected five group scope misconfigurations and verified representative resource access |
| [DHCP Deployment & Network Administration](Enterprise-Infrastructure-Lab/Phase-05-DHCP/README.md) | Windows Server 2025, DHCP, DNS, TCP/IP | Deployed an active DHCP scope supporting 101 addresses and verified automatic workstation addressing and reservations |
| [DHCP Outage & Network Recovery](Enterprise-Infrastructure-Lab/Phase-05-DHCP/Troubleshooting.md) | APIPA, PowerShell, Windows Network Diagnostics | Reproduced a DHCP service outage, diagnosed address assignment failure, and restored network connectivity with 0% packet loss |



### Automation Showcase

- [PowerShell Employee Provisioning Script](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Scripts/New-Employees.ps1)
- [Employee Provisioning Dataset](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Scripts/Employees.csv)
- [PowerShell Administrative Reference](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/PowerShell-Commands.md)
- [Departmental Group Membership & AGDLP Automation](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/Scripts/Set-DepartmentGroupMembership.ps1)
- [Departmental NTFS & SMB Deployment Automation](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/Scripts/New-DepartmentShares.ps1)
- [Security Group & Permissions Command Reference](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/PowerShell-Commands.md)

---


# 🖥️ 01 — Enterprise IT Support

### Windows Administration | Troubleshooting | Desktop Support

This section demonstrates hands-on technical troubleshooting using a Windows lab environment.

The exercises focus on identifying technical issues, investigating possible causes, applying corrective actions, and documenting results.

## Completed IT Support Case Studies

| Case Study | Technical Focus |
|---|---|
| Support 01 — Printer Troubleshooting | Printer configuration, test-page verification, and print troubleshooting |
| Support 02 — File Migration | File staging, copying, and migration verification |
| Support 03 — PDF Viewer Troubleshooting | Application behavior, file associations, and browser-based PDF viewing |
| Support 04 — Network Connectivity | TCP/IP troubleshooting, gateway connectivity, DNS resolution, and command-line diagnostics |
| Support 05 — Application Execution Restrictions | Windows administrative policies and application execution troubleshooting |
| Support 06 — NTFS Permissions | File permissions, ownership, access control, and Windows security |

### Technical Skills Developed

- Windows 10/11 desktop troubleshooting
- Command Prompt and PowerShell
- Network connectivity diagnostics
- DNS and TCP/IP fundamentals
- NTFS permissions and access control
- Application troubleshooting
- File management and migration
- Technical documentation

### [View Enterprise IT Support Documentation](IT-Support/README.md)

---

# 🎧 02 — Service Desk Simulations

### End-User Support | Incident Management | Enterprise IT Operations

This section contains **10 documented service desk training scenarios** involving common Tier 1 support requests and enterprise technical workflows.

The simulations provide practice in investigating reported problems, communicating with users, following technical procedures, and documenting troubleshooting decisions.

## Documented Service Desk Tickets

| Ticket | Scenario | Technical Focus |
|---|---|---|
| [01](IT-Support/ServiceDesk-Simulations/Ticket-01-Replacement-Workstation.md) | Replacement Workstation Deployment | PXE imaging, workstation configuration, and asset management |
| [02](IT-Support/ServiceDesk-Simulations/Ticket-02-Office-Wide-Printer-Outage.md) | Office-Wide Printer Outage | Print server troubleshooting and incident management |
| [03](IT-Support/ServiceDesk-Simulations/Ticket-03-Windows-Time-Synchronization.md) | Windows Time Synchronization | System configuration and time synchronization |
| [04](IT-Support/ServiceDesk-Simulations/Ticket-04-Second-Monitor-Graphics-Driver.md) | Second Monitor Not Detected | Graphics drivers, Windows updates, and remote support |
| [05](IT-Support/ServiceDesk-Simulations/Ticket-05-Password-Expiration-Account-Access.md) | Password Expiration | Authentication and account access |
| [06](IT-Support/ServiceDesk-Simulations/Ticket-06-Legal-Name-Change-Email-Alias.md) | Legal Name Change & Email Alias | Account administration and email identity |
| [07](IT-Support/ServiceDesk-Simulations/Ticket-07-Department-Transfer-Access-Management.md) | Department Transfer | Security group management and least-privilege access |
| [08](IT-Support/ServiceDesk-Simulations/Ticket-08-New-Employee-Provisioning.md) | New Employee Provisioning | Account creation and access assignment |
| [09](IT-Support/ServiceDesk-Simulations/Ticket-09-Remote-Shared-Drive-Connectivity.md) | Remote Shared-Drive Connectivity | VPN, DNS, and mapped network drives |
| [10](IT-Support/ServiceDesk-Simulations/Ticket-10-WiFi-Connectivity.md) | Wi-Fi Connectivity | Wireless network troubleshooting |

## Core Competencies

**Desktop & Endpoint Support**
- Windows workstation troubleshooting
- Device drivers and updates
- Workstation imaging and deployment
- Hardware and software support

**Identity & Access Management**
- User account provisioning
- Password-related access issues
- Security group membership
- Departmental access changes
- Email identity administration

**Networking & Connectivity**
- DNS troubleshooting
- VPN connectivity
- Wireless networking
- Mapped network drives
- Remote troubleshooting

**Service Desk Operations**
- Incident investigation
- Service request fulfillment
- User communication
- Technical documentation
- Escalation decisions
- Asset management

Individual case studies distinguish completed simulator actions from recommended procedures and unresolved outcomes.

### [Explore All 10 Service Desk Simulations](IT-Support/ServiceDesk-Simulations/README.md)

---



# 🏢 03 — Enterprise Infrastructure Lab

### Windows Server | Active Directory | DNS | Enterprise Systems Administration

The DuceTech Enterprise Infrastructure Lab is an independent, hands-on project designed to develop practical experience in deploying, administering, and troubleshooting enterprise IT infrastructure.

The environment is being developed to support 50 employee accounts, centralized authentication, departmental access management, workstation administration, and enterprise IT support operations.

## Completed Infrastructure Deployment

- Deployed Windows Server 2025 using VMware Workstation.
- Configured an isolated virtual enterprise network.
- Configured static IPv4 addressing.
- Installed Active Directory Domain Services and DNS Server roles.
- Established the ducetech.test Active Directory forest and domain.
- Promoted DT-DC01 to a domain controller.
- Configured forward and reverse DNS lookup functionality.
- Created and verified DNS A and PTR records.
- Validated LDAP SRV records for domain controller discovery.
- Executed PowerShell and DCDiag infrastructure diagnostics.
- Established virtual machine recovery checkpoints.
- Documented five technical troubleshooting incidents.

## Infrastructure Environment

| Component | Configuration |
|---|---|
| Server | DT-DC01 |
| Operating System | Windows Server 2025 Standard Evaluation |
| Virtualization | VMware Workstation |
| Active Directory Domain | ducetech.test |
| NetBIOS Domain | DUCETECH |
| Server IPv4 Address | 192.168.50.10 |
| Network | 192.168.50.0/24 |
| Network Type | Isolated Virtual LAN |
| Directory Services | Active Directory Domain Services |
| Name Resolution | Windows DNS Server |

## Infrastructure Development Roadmap

| Phase | Project | Status |
|---|---|---|
| 01 | Windows Server, Active Directory & DNS Deployment | ✅ Complete |
| 02 | Windows 11 Domain Integration | ✅ Complete |
| 03 | Organizational Units & Employee Account Provisioning | ✅ Complete |
| 04 | Security Groups & Access Management | ✅ Complete |
| 05 | DHCP Deployment & Administration | ✅ Complete |
| 06 | Group Policy Management | ⏳ Next |
| 07 | PowerShell Administration & Automation | ⏳ Planned |
| 08 | Enterprise IT Troubleshooting Scenarios | ⏳ Planned |
| 09 | Portfolio Consolidation & Final Documentation | ⏳ Planned |

## Phase 01 — Technical Documentation

| Document | Description |
|---|---|
| [Infrastructure Deployment](Enterprise-Infrastructure-Lab/Phase-01-Server-AD-DNS/README.md) | Architecture, configuration, implementation, and validation evidence |
| [Technical Troubleshooting Report](Enterprise-Infrastructure-Lab/Phase-01-Server-AD-DNS/Troubleshooting.md) | Five documented technical incidents, investigations, and outcomes |
| [PowerShell Command Reference](Enterprise-Infrastructure-Lab/Phase-01-Server-AD-DNS/PowerShell-Commands.md) | Administrative commands and infrastructure diagnostics |
| [Implementation Screenshots](Enterprise-Infrastructure-Lab/Screenshots/) | Ten screenshots documenting deployment and verification |

## Implementation Highlights

### Active Directory Administration

![Active Directory Infrastructure](Enterprise-Infrastructure-Lab/Screenshots/03-Active-Directory-Structure.png)

### PowerShell Infrastructure Verification

![PowerShell Verification](Enterprise-Infrastructure-Lab/Screenshots/06-PowerShell-AD-Verification.png)

### Domain Controller Diagnostics

![Domain Controller Diagnostics](Enterprise-Infrastructure-Lab/Screenshots/08B-DCDiag-Enterprise-DNS.png)


### Phase 02 — Workstation Deployment & Domain Integration

**Status:** Completed

Successfully integrated a Windows 11 Pro workstation into the DuceTech Active Directory environment, establishing centralized authentication and enterprise endpoint management.

**Key accomplishments:**

- Configured static IPv4 addressing and internal DNS.
- Verified network connectivity and domain controller discovery.
- Implemented standardized workstation naming.
- Joined DT-WS01 to the ducetech.test domain.
- Verified Active Directory computer object registration.
- Provisioned and authenticated a standard domain user.
- Verified centralized password policy enforcement.
- Diagnosed and resolved workstation and VMware integration issues.
- Established pre-deployment and post-deployment recovery snapshots.

**Project Documentation:**

- [Phase 02 — Project Overview](Enterprise-Infrastructure-Lab/Phase-02-Workstation-Domain-Join/README.md)
- [Troubleshooting Documentation](Enterprise-Infrastructure-Lab/Phase-02-Workstation-Domain-Join/Troubleshooting.md)
- [PowerShell & Command-Line Reference](Enterprise-Infrastructure-Lab/Phase-02-Workstation-Domain-Join/PowerShell-Commands.md)


## Technical Skills Developed

- Windows Server administration
- Active Directory Domain Services
- Domain controller deployment
- DNS administration and troubleshooting
- IPv4 network configuration
- PowerShell administration
- Infrastructure health diagnostics
- Virtual machine recovery management
- Technical incident documentation

Phase 01 core internal infrastructure functionality has been verified. Historical diagnostic errors remain documented, and additional enterprise services will be implemented in subsequent phases.


### Phase 03 — Organizational Units & Automated User Provisioning

Designed and implemented a structured Active Directory environment supporting 50 employee identities across five business departments.

**Key Accomplishments:**

- Created eight custom organizational units.
- Organized employee and workstation objects into designated OUs.
- Established standardized employee account naming conventions.
- Developed PowerShell automation for CSV-based employee provisioning.
- Automated the creation of 47 additional employee accounts.
- Validated 50 enabled accounts across five departments.
- Enforced initial password changes for newly provisioned employees.
- Verified domain authentication and Windows user profile initialization.
- Recovered a corrupted VMware virtual disk and validated critical domain controller services.

**Project Documentation:**

- [Phase 03 Implementation](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/README.md)
- [Troubleshooting and Incident Recovery](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Troubleshooting.md)
- [PowerShell Commands and Administrative Reference](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/PowerShell-Commands.md)
- [Employee CSV Dataset](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Scripts/Employees.csv)
- [PowerShell Provisioning Script](Enterprise-Infrastructure-Lab/Phase-03-OU-User-Provisioning/Scripts/New-Employees.ps1)

  
### Phase 04 — Security Groups & Resource Authorization

**Status:** Completed

Implemented an enterprise-style role-based access control environment using Active Directory security groups, AGDLP group nesting, NTFS permissions, and SMB network shares.

**Key Accomplishments:**

- Established dedicated Global and Domain Local security group organizational units.
- Configured and verified ten departmental security groups.
- Identified and corrected five security group scope misconfigurations.
- Automated departmental group membership assignments for 50 employee accounts.
- Implemented five AGDLP group nesting relationships.
- Created five secured departmental filesystem folders.
- Configured and verified 15 explicit NTFS permission entries.
- Deployed five SMB network shares with access-based enumeration.
- Verified ten share-level permission entries.
- Demonstrated authorized file creation and modification using a standard employee account.
- Successfully blocked four unauthorized departmental access attempts.
- Investigated and documented a local security token discrepancy.
- Applied enterprise access approval and least-privilege principles.

#### Implementation Results

| Metric | Result |
|---|---:|
| Employee Group Assignments | 50 |
| Global Security Groups | 5 |
| Domain Local Security Groups | 5 |
| Nested Group Relationships | 5 |
| Departmental Network Shares | 5 |
| NTFS Permission Entries | 15 |
| SMB Permission Entries | 10 |
| Expected Access Test Outcomes | 5/5 |

#### AGDLP Architecture

Accounts → Global Groups → Domain Local Groups → Permissions

Departmental employee identities receive resource access through centralized security group membership rather than individual filesystem permission assignments.

#### Implementation Evidence

**Automated Departmental Group Membership**

![Departmental Group Membership](Enterprise-Infrastructure-Lab/Screenshots/43-Employee-Group-Membership-Verification.png)

**AGDLP Membership Verification**

![Nested Security Group Membership](Enterprise-Infrastructure-Lab/Screenshots/45-Nested-Group-Membership-Verification.png)

**Departmental SMB Deployment**

![Departmental Network Shares](Enterprise-Infrastructure-Lab/Screenshots/52-Departmental-SMB-Share-Verification.png)

**Authorized Resource Access**

![Authorized IT Access](Enterprise-Infrastructure-Lab/Screenshots/55-Authorized-IT-Share-Access.png)

**Unauthorized Resource Access Prevention**

![Finance Access Denied](Enterprise-Infrastructure-Lab/Screenshots/56B-Unauthorized-Finance-Access.png)

**Project Documentation:**

- [Phase 04 Implementation](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/README.md)
- [Troubleshooting and Incident Documentation](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/Troubleshooting.md)
- [PowerShell Command Reference](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/PowerShell-Commands.md)
- [Departmental Group Membership Script](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/Scripts/Set-DepartmentGroupMembership.ps1)
- [Departmental Share Deployment Script](Enterprise-Infrastructure-Lab/Phase-04-Groups-Permissions/Scripts/New-DepartmentShares.ps1)

*Representative access testing was performed using one standard IT employee account. The local security token discrepancy remains documented for future investigation. Consolidated automation scripts have not been independently execution-tested.*


### Phase 05 — DHCP Deployment & Network Address Management

**Status: Completed**

Deployed and administered Dynamic Host Configuration Protocol (DHCP) within the DuceTech enterprise infrastructure environment to automate workstation network configuration and support future network expansion.

#### Key Accomplishments

- Installed the DHCP Server role on Windows Server 2025.
- Authorized the DHCP server within Active Directory.
- Created and activated an IPv4 scope supporting 101 addresses.
- Configured automatic distribution of internal DNS settings.
- Transitioned DT-WS01 from static to dynamic IP addressing.
- Verified DHCP leases from both client and server perspectives.
- Configured and tested a DHCP reservation.
- Verified network connectivity, DNS resolution, and domain controller discovery following DHCP migration.
- Reproduced a controlled DHCP service outage.
- Diagnosed DHCP renewal failure and APIPA address assignment.
- Restored DHCP services and verified workstation connectivity.
- Documented administrative incidents, root cause analysis, and recovery procedures.

#### Implementation Results

| Metric | Result |
|---|---|
| DHCP Servers Deployed | 1 |
| Active IPv4 Scopes | 1 |
| Address Pool Capacity | 101 |
| DHCP Address Range | 192.168.50.100–192.168.50.200 |
| Lease Duration | 8 Days |
| Workstations Migrated to DHCP | 1 |
| Verified DHCP Reservations | 1 |
| Controlled DHCP Outages Resolved | 1 |
| Post-Recovery Packet Loss | 0% |

#### Network Addressing Architecture

The domain controller retains its static IP address of 192.168.50.10 while providing DHCP, DNS, Active Directory, and departmental file services.

The domain-joined workstation receives its reserved address of 192.168.50.100 automatically through DHCP.

#### Implementation Evidence

**DHCP Scope and Options Verification**

![DHCP Scope Configuration](Enterprise-Infrastructure-Lab/Screenshots/67-DHCP-Scope-And-Options-Verification.png)

**Successful Workstation DHCP Assignment**

![Workstation DHCP Lease](Enterprise-Infrastructure-Lab/Screenshots/69-Workstation-DHCP-Lease-Verification.png)

**DHCP Reservation Verification**

![DHCP Reservation](Enterprise-Infrastructure-Lab/Screenshots/73-DHCP-PowerShell-Reservation-Verification.png)

**APIPA Troubleshooting**

![APIPA Diagnostics](Enterprise-Infrastructure-Lab/Screenshots/76B-DHCP-Client-APIPA-Diagnostics.png)

**Post-Recovery Connectivity Verification**

![Network Recovery](Enterprise-Infrastructure-Lab/Screenshots/78C-PostRecovery-Connectivity-Verification.png)

#### Project Documentation

- [Phase 05 Implementation](Enterprise-Infrastructure-Lab/Phase-05-DHCP/README.md)
- [Troubleshooting and Incident Documentation](Enterprise-Infrastructure-Lab/Phase-05-DHCP/Troubleshooting.md)
- [PowerShell and Network Command Reference](Enterprise-Infrastructure-Lab/Phase-05-DHCP/PowerShell-Commands.md)

Testing was conducted on one representative workstation within an isolated VMware network. Post-outage verification confirmed IPv4 connectivity and DNS resolution. DHCP failover and multi-subnet deployment were outside the scope of this phase.


### Phase 06 — Group Policy Management

Implemented and validated enterprise Group Policy configurations within Active Directory.

- Department-specific Control Panel restrictions
- User and computer policy targeting
- Removable storage restrictions
- Five-minute workstation inactivity policy
- GPO troubleshooting, registry validation, and policy restoration
- Host performance bottleneck investigation

**Status:** Implementation and documentation complete; Help Desk scenarios pending.

[View Phase 06 Documentation](Enterprise-Infrastructure-Lab/Phase-06-Group-Policy/README.md)



---

# 🔐 04 — Security Operations & SOC Home Lab

### Windows Security | Network Investigation | Threat Detection

The DuceTech SOC Home Lab is an independent cybersecurity training environment focused on developing foundational Security Operations Center skills.

This project documents the process of building an enterprise-style Windows environment and developing experience in system administration, security logging, network investigation, and incident analysis.

The long-term objective is to progress toward centralized security monitoring, endpoint telemetry collection, and structured incident response.

## 🎯 SOC Lab Objectives

- Develop practical cybersecurity experience beyond certifications
- Build and administer an enterprise-style Windows environment
- Investigate Windows security and system events
- Analyze authentication activity and PowerShell execution
- Strengthen TCP/IP and network investigation skills
- Deploy Sysmon for endpoint telemetry
- Build an Elastic SIEM for centralized log analysis
- Simulate adversary activity in an isolated lab environment
- Apply MITRE ATT&CK concepts to security investigations
- Document findings and troubleshooting procedures

## 📚 SOC Lab Progress

| Phase | Project | Status |
|---|---|---|
| 01 | Infrastructure | ✅ Complete |
| 02 | Windows Administration | ✅ Complete |
| 03 | Network Security & Investigation | ✅ Complete |
| 04 | Sysmon Deployment | ⏳ Planned |
| 05 | Elastic SIEM | ⏳ Planned |
| 06 | Kali Linux Attacker VM | ⏳ Planned |
| 07 | Incident Response & Detection | ⏳ Planned |

## 🖥️ Lab Environment

### Hardware

- AMD Ryzen 5 5600X
- 16 GB RAM
- NVIDIA RTX 2060
- External storage

### Currently Used Software & Tools

- VMware Workstation Pro
- Windows 11
- PowerShell
- Windows Event Viewer
- GitHub
- Windows networking utilities

### Planned Technologies

- Sysmon
- Elastic Stack / Elastic SIEM
- Kali Linux
- Ubuntu Server
- MITRE ATT&CK-based investigation exercises

## 🔎 Security Investigation Areas

### Windows Event Analysis

- Successful authentication events — Event ID 4624
- Failed authentication events — Event ID 4625
- PowerShell script block logging — Event ID 4104
- Logon types and authentication behavior
- Process execution and investigation context

### Network Security & Investigation

- TCP/IP fundamentals
- Active network connections
- Listening ports and services
- Process-to-network correlation
- Windows network diagnostic utilities
- Investigation of unexpected network behavior

### Future SOC Development

The next stages of the lab will focus on:

1. Deploying and configuring Sysmon.
2. Collecting and reviewing endpoint telemetry.
3. Establishing centralized log collection using Elastic.
4. Practicing SIEM alert investigation.
5. Building repeatable incident investigation workflows.
6. Documenting security findings and response recommendations.

These are planned development activities, not completed implementations.

---

# 🧪 Supplemental Cybersecurity Training — TryHackMe

Alongside the DuceTech lab, I use TryHackMe training environments to reinforce security concepts and develop familiarity with defensive investigation workflows.

## SOC Fundamentals

- Reviewed the purpose and structure of a Security Operations Center.
- Studied common SOC responsibilities and analyst workflows.
- Reinforced alert handling, investigation, and escalation concepts.
- Practiced evaluating activity within a security context.

## Defensive Security Intro

- Practiced foundational defensive security concepts.
- Explored how suspicious activity can be identified and investigated.
- Reinforced evidence-based investigation and response principles.

## Offensive Security Intro

- Practiced introductory offensive security concepts in a simulated environment.
- Explored how weaknesses may be identified from an attacker perspective.
- Applied these concepts to better understand defensive security considerations.

## SIEM Alert Triage

- Practiced introductory security alert review and triage.
- Reinforced the importance of evaluating event context.
- Developed familiarity with investigation and escalation decisions.

---

# 🛠️ Technical Skills & Tools

| Category | Technologies & Concepts |
|---|---|
| Operating Systems | Windows 10/11, Windows Server 2025 |
| Desktop Support | Hardware/software troubleshooting, driver updates, workstation configuration |
| Enterprise Infrastructure | AD DS, domain controllers, forest and domain deployment |
| DNS Administration | Forward and reverse lookup zones, A records, PTR records, SRV records |
| Networking | TCP/IP, static and dynamic IPv4 addressing, DNS, DHCP, VPN, wireless connectivity, mapped drives |
| DHCP Administration | IPv4 scopes, lease management, reservations, DHCP options, APIPA troubleshooting, service restoration |
| Windows Administration | PowerShell, Command Prompt, Event Viewer, NTFS permissions |
| Infrastructure Diagnostics | DCDiag, nslookup, Resolve-DnsName, ipconfig |
| Identity & Access | User provisioning, security groups, account administration, least privilege |
| Endpoint Deployment | PXE boot, workstation imaging, device staging, asset management |
| Security Operations | Windows event logs, authentication analysis, PowerShell logging, alert triage |
| Virtualization | VMware Workstation, virtual networking, VMware Tools, snapshots |
| Documentation | GitHub, Markdown, technical case studies, troubleshooting records |

*Skills listed include hands-on lab activities, simulator exercises, and foundational technical study. Individual case studies provide the specific evidence and scope of work.*

---

# 📁 Repository Organization

The repository is organized to separate hands-on IT Support work, Service Desk training, enterprise infrastructure administration, and cybersecurity investigations.

```text
DuceTech-IT-Lab/
│
├── IT-Support/
│   ├── README.md
│   └── ServiceDesk-Simulations/
│       ├── README.md
│       ├── Ticket-01-Replacement-Workstation.md
│       ├── ...
│       └── Ticket-10-WiFi-Connectivity.md
│

├── Enterprise-Infrastructure-Lab/
│   ├── Phase-01-Server-AD-DNS/
│   │   ├── README.md
│   │   ├── Troubleshooting.md
│   │   └── PowerShell-Commands.md
│   ├── Phase-02-Workstation-Domain-Join/
│   │   ├── README.md
│   │   ├── Troubleshooting.md
│   │   └── PowerShell-Commands.md
│   ├── Phase-03-OU-User-Provisioning/
│   │   ├── README.md
│   │   ├── Troubleshooting.md
│   │   ├── PowerShell-Commands.md
│   │   └── Scripts/
│   │       └── New-Employees.ps1
│   ├── Phase-04-Groups-Permissions/
│   │   ├── README.md
│   │   ├── Troubleshooting.md
│   │   ├── PowerShell-Commands.md
│   │   └── Scripts/
│   │       ├── Set-DepartmentGroupMembership.ps1
│   │       └── New-DepartmentShares.ps1
│   ├── Phase-05-DHCP/
│   │   ├── README.md
│   │   ├── Troubleshooting.md
│   │   └── PowerShell-Commands.md
│   └── Screenshots/
│
├── Phase-01-Infrastructure/
├── Phase-02-Windows-Administration/
├── Phase-03-Network-Security/
├── Phase-04-Sysmon/
├── Phase-05-Elastic-SIEM/
├── Phase-06-Kali-Linux/
├── Phase-07-Incident-Response/
│
├── Network-Diagrams/
└── README.md
```

*Planned SOC phase directories are shown as part of the project roadmap and may not yet contain completed work.*

---

# 📈 Professional Development Goals

My technical development focuses on building a strong foundation in enterprise IT support while continuing to develop cybersecurity and security operations skills.

### Near-Term Priorities

- Strengthen Windows desktop troubleshooting skills
- Continue practicing service desk scenarios
- Improve technical documentation and case-study quality
- Expand knowledge of enterprise identity and access management
- Develop familiarity with Microsoft 365, Entra ID, and Intune
- Continue improving network troubleshooting and endpoint support

### Long-Term Priorities

- Advance Windows and enterprise system administration skills
- Develop stronger incident investigation capabilities
- Gain experience with endpoint telemetry and SIEM platforms
- Expand knowledge of detection engineering and security monitoring
- Continue progressing toward Security Operations responsibilities

---

# 📖 Documentation Approach

Each project is documented with an emphasis on:

1. **Technical Objective** — What the exercise was designed to accomplish.
2. **Environment** — The tools, systems, and technologies involved.
3. **Investigation or Implementation** — The technical actions performed.
4. **Verification** — The available evidence supporting the outcome.
5. **Lessons Learned** — Technical insights and areas for improvement.

Where outcomes are incomplete or evidence is unavailable, the documentation identifies those limitations rather than claiming unverified results.

---

# 🎓 Certifications & Education

- **CompTIA Security+ (SY0-701)** — Earned July 2026
- **Google Cybersecurity Professional Certificate** — Completed August 2026
- **Computer Science (Information Systems) Coursework (92 Credit Hours Completed)** — Tuskegee University

---

# 🚀 Portfolio Purpose

DuceTech represents my commitment to developing technical proficiency through continuous learning, practical exercises, troubleshooting, and structured documentation.

My goal is to apply these skills in professional Help Desk, Desktop Support, IT Support, and eventually Security Operations environments.

**Enterprise IT Support is the foundation. Security Operations is the progression.**

---

**DuceTech | Enterprise IT Support • Service Desk Operations • Cybersecurity**

*Independent technical training, hands-on labs, and professional development.*
