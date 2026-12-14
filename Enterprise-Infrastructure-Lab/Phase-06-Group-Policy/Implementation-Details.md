# Phase 06 — Group Policy Management & Endpoint Security

## Project Overview

This phase expands the DuceTech enterprise infrastructure
environment through centralized Group Policy administration,
departmental access restrictions, endpoint security controls,
policy verification, and structured incident troubleshooting.

Group Policy Objects (GPOs) were created, configured, linked,
and validated within an existing Active Directory environment
supporting 50 employee accounts across five departments.

The project demonstrates practical enterprise IT administration
and Help Desk troubleshooting capabilities using Windows Server,
Active Directory, Group Policy Management, RSAT, PowerShell,
Command Prompt, and VMware Workstation.

---

## 1. Project Objectives

- Administer centralized Group Policy Objects.
- Implement department-specific user restrictions.
- Configure workstation-level security policies.
- Understand Group Policy scope, inheritance, and processing.
- Verify policy application using resultant policy reports.
- Validate policy settings through registry inspection.
- Perform functional endpoint security testing.
- Diagnose and resolve Group Policy delivery failures.
- Perform remote Active Directory password administration.
- Document infrastructure incidents and corrective actions.

---

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Hypervisor | VMware Workstation |
| Domain | ducetech.test |
| NetBIOS Domain | DUCETECH |
| Domain Controller | DT-DC01 |
| Server OS | Windows Server 2025 |
| Client VM | Windows11-Lab |
| Client Hostname | DT-WS01 |
| Client OS | Windows 11 |
| Domain Controller IP | 192.168.50.10 |
| Workstation IP | 192.168.50.100 |
| Employee Accounts | 50 |
| Departments | 5 |
| DNS and DHCP | DT-DC01 |
| Administration | GPMC, RSAT, PowerShell, CMD |

The domain controller provides Active Directory, DNS, DHCP,
authentication, and centralized Group Policy services.

The workstation receives domain policies according to its
computer OU and the signed-in user's OU.

---

## 3. Group Policy Architecture

```mermaid
flowchart TD
    A["DT-DC01 - Domain Controller"] --> B["ducetech.test"]
    B --> C["DuceTech OU"]
    B --> D["Domain Controllers OU"]
    C --> E["Employees OU"]
    C --> F["Workstations OU"]
    C --> G["Groups OU"]
    E --> H["Finance OU"]
    E --> I["IT OU"]
    E --> J["Other Department OUs"]
    H --> K["Control Panel Restriction"]
    F --> L["Removable Storage Restriction"]
    F --> M["Inactivity Lock"]
    K --> N["Ted Doodle"]
    I --> O["James Carter"]
    L --> P["DT-WS01"]
    M --> P
```

### Group Policy Processing

Group Policy generally follows the LSDOU processing order:

1. Local
2. Site
3. Domain
4. Organizational Unit

Policies linked to nested OUs are generally processed after
parent OU policies.

Policy precedence can also be affected by enforced links,
blocked inheritance, security filtering, WMI filtering,
and link order.

### User vs. Computer Configuration

| Configuration | Target | Example |
|---|---|---|
| User Configuration | User account | Control Panel restriction |
| Computer Configuration | Computer account | Removable storage restriction |
| Computer Configuration | Computer account | Automatic inactivity lock |

User policies follow the applicable user scope, while computer
policies follow the applicable computer scope under normal
Group Policy processing.

---

## 4. Infrastructure Health Verification

Before deploying Group Policy, the existing enterprise
infrastructure was validated.

### Verification Results

| Component | Result |
|---|---|
| Active Directory Domain Services | Running |
| DNS Service | Running |
| DHCP Service | Running |
| Domain Identification | Passed |
| Employee Account Count | 50 |
| DNS Diagnostics | Passed |
| Workstation Domain Connectivity | Passed |
| SYSVOL Accessibility | Passed |

### Administrative Commands

```powershell
hostname

Get-Service NTDS,DNS,DHCPServer

Get-ADDomain

Get-ADUser -Filter * -SearchBase "OU=Employees,OU=DuceTech,DC=ducetech,DC=test" |
    Measure-Object

dcdiag /test:DNS /DnsBasic
```

Workstation connectivity and domain discovery were verified
using:

```cmd
ipconfig /all
ping 192.168.50.10
nltest /dsgetdc:ducetech.test
nslookup DT-DC01.ducetech.test
dir \\ducetech.test\SYSVOL
```

---

## 5. Group Policy Deployment

Three custom Group Policy Objects were implemented.

| GPO | Configuration | Linked OU |
|---|---|---|
| GPO-Finance-ControlPanel-Restriction | User | Finance |
| GPO-Workstations-RemovableStorage-Restriction | Computer | Workstations |
| GPO-Workstations-Inactivity-Lock | Computer | Workstations |

Existing default domain policies were preserved.

---

## 6. Finance Department Control Panel Restriction

### Objective

Restrict access to Control Panel and Windows PC settings
for employees within the Finance organizational unit.

### Policy Configuration

**GPO:** GPO-Finance-ControlPanel-Restriction

**Linked OU:**

```text
ducetech.test
└── DuceTech
    └── Employees
        └── Finance
```

**Configuration Path:**

```text
User Configuration
└── Policies
    └── Administrative Templates
        └── Control Panel
            └── Prohibit access to Control Panel and PC settings
```

**Policy State:** Enabled

### Functional Verification

The policy was tested using two standard domain accounts.

| Employee | Department | Expected | Actual |
|---|---|---|---|
| Ted Doodle | Finance | Access denied | Access denied |
| James Carter | IT | Access allowed | Access allowed |

The Finance employee received the Windows restriction
message when attempting to launch Control Panel.

The IT employee retained normal Control Panel access.

This validated departmental policy targeting and isolation
between organizational units.

### Evidence

![Finance policy editor navigation](../Screenshots/79-Finance-GPO-Editor-Navigation.png)

![Finance restriction enforced](../Screenshots/81-Finance-GPO-Applied-Access-Denied.png)

![IT department policy isolation](../Screenshots/82-IT-GPO-Isolation-Verified.png)

---

## 7. Workstation Removable Storage Restriction

### Objective

Implement centralized removable storage access restrictions
to reduce unauthorized data transfers through removable media.

### Policy Configuration

**GPO:** GPO-Workstations-RemovableStorage-Restriction

**Linked OU:** DuceTech / Workstations

**Configuration Path:**

```text
Computer Configuration
└── Policies
    └── Administrative Templates
        └── System
            └── Removable Storage Access
                └── All Removable Storage classes: Deny all access
```

**Policy State:** Enabled

### Policy Verification

```cmd
gpupdate /target:computer /force
gpresult /r /scope computer
```

The workstation reported the custom removable storage GPO
under Applied Group Policy Objects.

The domain controller did not receive this workstation-specific
policy, confirming OU-based computer policy isolation.

### Registry Verification

```cmd
reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\RemovableStorageDevices" /v Deny_All
```

**Observed Result:**

```text
Deny_All    REG_DWORD    0x1
```

The registry value confirmed that the machine-level restriction
was configured on DT-WS01.

Physical removable media enforcement testing was deferred to
avoid exposing the external recovery drive to unnecessary risk.

### Evidence

![Removable storage policy enabled](../Screenshots/83-Workstation-RemovableStorage-Policy-Enabled.png)

![Removable storage registry verification](../Screenshots/85-Workstation-RemovableStorage-Registry-Verified.png)

---

## 8. Automatic Workstation Inactivity Lock

### Objective

Reduce unauthorized access to unattended workstations by
automatically locking inactive user sessions.

### Policy Configuration

**GPO:** GPO-Workstations-Inactivity-Lock

**Linked OU:** DuceTech / Workstations

**Configuration Path:**

```text
Computer Configuration
└── Policies
    └── Windows Settings
        └── Security Settings
            └── Local Policies
                └── Security Options
                    └── Interactive logon: Machine inactivity limit
```

**Configured Value:** 300 seconds (5 minutes)

The five-minute threshold represents the selected lab security
standard rather than a universal regulatory requirement.

### Registry Verification

```cmd
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v InactivityTimeoutSecs
```

**Observed Result:**

```text
InactivityTimeoutSecs    REG_DWORD    0x12c
```

The hexadecimal value 0x12c corresponds to 300 seconds.

### Functional Verification

DT-WS01 automatically reached the Windows lock screen
during the inactivity test.

This demonstrated functional workstation locking following
centralized policy deployment.

Post-unlock application session preservation was not
separately confirmed.

### Evidence

![Inactivity policy configured](../Screenshots/86-Workstation-Inactivity-Lock-Policy-Configured.png)

![Inactivity registry verification](../Screenshots/87-Workstation-Inactivity-Lock-Registry-Verified.png)

![Automatic workstation lock](../Screenshots/88-Workstation-Automatic-Lock-Enforcement.png)

---

## 9. Group Policy Incident Troubleshooting

### Incident DT-GPO-001 — Disabled Finance GPO Link

A controlled policy delivery failure was introduced by
temporarily disabling the Finance restriction GPO link.

### Reported Issue

A Finance employee could access Control Panel despite
the configured departmental restriction.

### Investigation

- Verified the affected user's domain identity.
- Confirmed Finance OU placement.
- Confirmed domain controller communication.
- Successfully refreshed user policies.
- Examined resultant Group Policy information.
- Identified the disabled GPO link.

### Diagnostic Evidence

```text
GPO-Finance-ControlPanel-Restriction
    Filtering: Disabled (Link)
```

### Root Cause

The GPO remained configured, but its link to the Finance
organizational unit was disabled.

### Corrective Action

Re-enabled the existing GPO link through Group Policy Management.

No policy recreation, password reset, registry modification,
or domain service restart was required.

### Troubleshooting Workflow

```mermaid
flowchart TD
    A["Employee reports incorrect policy behavior"] --> B["Verify identity and OU"]
    B --> C["Refresh user policy"]
    C --> D["Inspect gpresult"]
    D --> E{"Expected GPO applied?"}
    E -->|Yes| F["Investigate settings and policy conflicts"]
    E -->|No| G["Inspect filtering and GPO links"]
    G --> H["Disabled link identified"]
    H --> I["Re-enable existing link"]
    I --> J["Refresh user policy"]
    J --> K["Verify restriction enforcement"]
    K --> L["Incident resolved"]
```

### Resolution Verification

| Check | Result |
|---|---|
| GPO link enabled | Passed |
| User policy refresh | Passed |
| Finance GPO applied | Passed |
| Control Panel access denied | Passed |
| Incident status | Resolved |

### Evidence

![Policy failure reproduced](../Screenshots/89-Finance-GPO-Failure-Reproduced.png)

![GPO link restored](../Screenshots/90-Finance-GPO-Link-Restored.png)

![Policy enforcement restored](../Screenshots/91-Finance-GPO-Enforcement-Restored.png)

---

## 10. Remote Active Directory Administration

During Finance policy testing, an employee password issue
required administrative intervention.

The Active Directory PowerShell module was verified on
DT-WS01, enabling remote domain account administration
through RSAT.

### Administrative Tasks

- Verified the affected employee account.
- Checked account enabled and lockout status.
- Identified a password policy rejection.
- Reset the password using secure credential input.
- Required a password change at next logon.
- Verified successful employee authentication.

### Administrative Commands

```powershell
Get-Module -ListAvailable ActiveDirectory

Get-ADUser -Identity "t.doodle" -Properties LockedOut

Set-ADAccountPassword -Identity "t.doodle" -Reset `
    -NewPassword (Read-Host "Enter temporary password" -AsSecureString) `
    -ErrorAction Stop

Set-ADUser -Identity "t.doodle" -ChangePasswordAtLogon $true

Get-ADUser -Identity "t.doodle" -Properties LockedOut,pwdLastSet |
    Select-Object Name,Enabled,LockedOut,pwdLastSet
```

The password complexity error demonstrated the importance of
distinguishing a successful password reset from independently
setting the change-password-at-logon requirement.

No account passwords were included in project documentation.

### Evidence

![Password policy rejection](../Screenshots/80-AD-Password-Complexity-Error.png)

---

## 11. Infrastructure Incident — Workstation Performance

### Incident INC-009

The Windows 11 workstation experienced significant
performance degradation during lab administration.

### Diagnostic Findings

| Resource | Observed Measurement |
|---|---|
| Host CPU utilization | Approximately 12–13% |
| Host memory utilization | 94% |
| Available host memory | 1023 MB |
| External disk active time | 100% |
| External disk response time | 620 ms |
| Internal NVMe activity | Approximately 1% |

The measurements indicated substantial external storage
contention and host memory pressure.

### Corrective Action

The workstation VM was gracefully shut down and migrated
from external USB storage to the internal NVMe SSD.

The migration included:

- Verification of available destination storage.
- Preservation of the virtual machine disk chain.
- File transfer using Robocopy.
- Verification of the active virtual disk configuration.
- VMware virtual disk chain consistency validation.
- Registration of the migrated virtual machine.
- Preservation of the original files for recovery.

### Migration Results

| Verification | Result |
|---|---|
| Files copied | 27 |
| Failed files | 0 |
| Mismatched files | 0 |
| Data transferred | Approximately 153 GiB |
| Transfer duration | Approximately 34 minutes |
| Virtual disk chain | Consistent |
| Workstation startup | Successful |
| Workstation responsiveness | Improved |

### Post-Migration Connectivity

Initial domain connectivity testing identified an APIPA
address on the isolated domain network adapter.

The domain controller was discovered to be powered off.

After restoring the domain controller and renewing the
workstation DHCP lease, the workstation regained its
reserved address of 192.168.50.100.

Domain discovery, DNS resolution, SYSVOL accessibility,
and Group Policy reporting were successfully verified.

### Limitations

Post-migration resource utilization was not quantitatively
benchmarked. Responsiveness improvement was observed
during subsequent lab operations.

Physical external drive failure was not established.

### Evidence

![Host memory pressure](../Screenshots/INC-009-Host-Memory-Pressure.png)

![External storage bottleneck](../Screenshots/INC-009-External-Disk-Bottleneck.png)

---

## 12. Group Policy Administrative Tools

| Tool | Purpose |
|---|---|
| Group Policy Management | Create, link, and administer GPOs |
| Group Policy Management Editor | Configure policy settings |
| gpupdate | Refresh applicable policies |
| gpresult | Inspect resultant Group Policy |
| Registry query | Verify effective configuration values |
| whoami | Confirm administrative or employee identity |
| hostname | Confirm execution environment |
| RSAT | Remote Active Directory administration |
| PowerShell | Account administration and diagnostics |
| Task Manager | Resource utilization analysis |
| Robocopy | Reliable virtual machine file migration |

---

## 13. Enterprise IT and Healthcare Relevance

The controls implemented in this phase demonstrate
practical endpoint administration relevant to enterprise
and healthcare IT support environments.

Applicable responsibilities include:

- Centralized Windows endpoint administration.
- Department-specific configuration enforcement.
- Unauthorized access prevention.
- Removable media access management.
- Unattended workstation protection.
- Remote employee account administration.
- Group Policy troubleshooting.
- Infrastructure performance investigation.
- Incident remediation and documentation.

These controls can support organizational security and
privacy objectives but do not independently establish
regulatory compliance.

---

## 14. Skills Demonstrated

- Active Directory Group Policy administration
- Organizational unit-based policy targeting
- User and computer configuration management
- Endpoint security configuration
- Resultant Set of Policy analysis
- Windows registry verification
- Group Policy failure diagnosis
- Remote Active Directory administration
- Password policy troubleshooting
- Windows performance diagnostics
- Virtual machine storage migration
- DHCP and domain connectivity recovery
- Root cause analysis
- Technical documentation

---

## 15. Validation Summary

| Objective | Status |
|---|---|
| Infrastructure health verification | Passed |
| Finance GPO configuration | Passed |
| Finance restriction enforcement | Passed |
| IT department isolation | Passed |
| Workstation removable storage configuration | Passed |
| Removable storage registry verification | Passed |
| Physical removable media enforcement | Deferred |
| Workstation inactivity configuration | Passed |
| Automatic workstation lock | Passed |
| Post-unlock session preservation | Not separately verified |
| GPO failure reproduction | Passed |
| GPO root cause identification | Passed |
| GPO remediation | Passed |
| Remote password administration | Passed |
| Workstation migration and recovery | Passed |
| Supplemental Help Desk assessment | Deferred |

---

## 16. Supporting Documentation

- [Troubleshooting and Incident Resolution](Troubleshooting.md)
- [PowerShell and Administrative Commands](PowerShell-Commands.md)
- [Enterprise Infrastructure Screenshots](../Screenshots/)

---

## 17. Project Status at Original Implementation Checkpoint

Technical implementation and primary policy validation
have been completed.

Supplemental Help Desk scenario assessment and final
documentation review remain pending.

The DuceTech environment now supports centralized user
restrictions, workstation security configuration, policy
verification, and structured Group Policy incident resolution.
