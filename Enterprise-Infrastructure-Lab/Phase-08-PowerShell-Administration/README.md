
# Phase 08 — PowerShell Administration & Automation

## Overview

Applied PowerShell to enterprise account administration, access auditing, system diagnostics, service troubleshooting, and repeatable administrative reporting within the DuceTech Active Directory environment.

## Verified Accomplishments

- Audited 50 Active Directory employee accounts across five departments.
- Investigated account status, lockouts, and password expiration.
- Validated AGDLP group nesting and SMB/NTFS permissions.
- Confirmed authorized IT share access and denied Finance share access using a standard employee account.
- Diagnosed and restored a controlled Print Spooler service failure.
- Analyzed workstation CPU, memory, processes, and Windows event logs.
- Developed and executed a reusable employee account reporting script.
- Recovered a corrupted VMware domain controller virtual disk and verified domain functionality.

## Administrative Automation

The employee account audit script retrieves Active Directory account information and exports a structured CSV report for administrative review.

| Audit Metric | Verified Result |
|---|---:|
| Employee accounts | 50 |
| Departments | 5 |
| Employees per department | 10 |
| Disabled accounts | 0 |
| Locked accounts | 0 |
| Password expired or change-required flags | 47 |

The password flags are consistent with initial account provisioning requirements, although individual causes were not independently verified.

![Employee Account Audit](../Screenshots/92-PowerShell-Employee-Account-Audit.png)

## Automation Workflow

```mermaid
flowchart TD
    A[Active Directory] --> B[PowerShell Account Query]
    B --> C[Process Account Properties]
    C --> D[Export CSV Report]
    D --> E[Validate Records and Department Counts]
    E --> F[Administrative Review]
```

## Troubleshooting Experience

| Incident | Diagnostic Approach | Status |
|---|---|---|
| Virtual disk corruption | VMware disk repair and infrastructure validation | Operational recovery verified |
| Print Spooler failure | Service inspection and recovery | Service restored |
| Workstation performance | CPU, memory, and process analysis | Initial assessment completed |
| Cryptographic Services failure | Event correlation, CHKDSK, SFC, and DISM | Open — remediation deferred |

The recurring Cryptographic Services failure revealed Windows system file integrity violations and DISM error 4448. Further remediation was deferred pending backup verification and additional investigation.

## Technologies and Skills

- Windows PowerShell
- Active Directory administration
- AGDLP and role-based access control
- SMB and NTFS permissions
- CSV reporting and administrative automation
- Windows service management
- Event log analysis
- System integrity diagnostics
- VMware virtual disk recovery

## Supporting Documentation

- [Troubleshooting and Incident Analysis](Troubleshooting.md)
- [PowerShell Command Reference](PowerShell-Commands.md)
- [Employee Account Audit Script](Scripts/Get-EmployeeAccountAudit.ps1)
- [Enterprise Infrastructure Lab](../README.md)

## Key Takeaway

Effective IT administration combines automation, evidence-based troubleshooting, least-privilege access, and verification. Successful command execution alone does not guarantee a successful operational outcome.
