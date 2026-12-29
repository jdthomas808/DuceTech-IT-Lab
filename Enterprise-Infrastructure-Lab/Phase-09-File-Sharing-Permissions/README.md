# Phase 09 — File Sharing & Permissions Reinforcement

## Overview

Applied structured IT support troubleshooting to a Windows Server 2025 and Windows 11 Active Directory lab. The focus was diagnosing why users could not access, modify, or locate shared files, restoring the correct access, and verifying results using a standard domain employee account.

This phase also included an unplanned infrastructure recovery before the controlled support scenarios.

## Completed scenarios

| Scenario | Investigation | Verified outcome |
|---|---|---|
| Infrastructure recovery (unplanned) | Windows evaluation expiry, DHCP/IP configuration, DNS, domain discovery and workstation trust | Network connectivity, secure channel, SYSVOL and SMB access restored |
| DT-FS-001 — Read-only share | Compared SMB share permissions with NTFS permissions | Restored write access to the IT share; file write/read succeeded |
| DT-FS-002 — Department transfer | Moved the employee's AD object and updated departmental group membership | Finance access granted; former IT access denied |
| DT-FS-003 — Network drive mapping | Mapped Finance as F: manually, then deployed a user-side Group Policy Preference | F: automatically recreated and test file read without manual mapping |
| DT-FS-004 — Missing mapped drive | Isolated a disabled GPO link by testing the direct UNC path and inspecting resultant policy | Restored GPO link; F: and file access returned |
| DT-SEC-001 — Excessive access | Traced unexpected HR share access through AD group nesting and existing resource permissions | Removed only the incorrect HR membership; Finance retained and HR denied |

## Environment

| Component | Configuration |
|---|---|
| Domain | `ducetech.test` |
| Domain controller | DT-DC01 — 192.168.50.10 |
| Workstation | DT-WS01 — DHCP reservation 192.168.50.100 |
| Internal network | 192.168.50.0/24 |
| Test identity | `DUCETECH\j.carter` (standard employee) |
| Authorization model | AGDLP (Accounts → Global groups → Domain Local groups → Permissions) |
| Finance drive mapping | F: → `\\DT-DC01\Finance` |

## How access works

```mermaid
flowchart LR
    A["James Carter"] --> B["GG-Finance-Users"]
    B --> C["DL-Finance-Share-Modify"]
    C --> D["SMB: Change"]
    C --> E["NTFS: Modify"]
    D --> F["Finance share: effective Modify"]
    E --> F
    G["Finance OU"] --> H["Finance Drive Mapping GPO"]
    H --> I["F: mapped drive"]
    I --> F
```

- **Security groups** identify who is entitled to access a resource.
- **SMB permissions** control access through a network share.
- **NTFS permissions** govern access to the underlying files and folders. When accessing a share over the network, the requested operation must be allowed by both permission layers.
- **Organizational units (OUs)** organize directory objects and provide scope for linked GPOs. Moving a user to another OU does not automatically change security group membership.
- **Drive mapping** provides a convenient drive letter for a network path; it does not itself grant access.

## Final validation

| Check | Result |
|---|---|
| Core services (AD DS, DNS, DHCP, Server) | Running |
| Employee accounts | 50 |
| Department shares | 5 |
| Custom GPOs | 4 configured across the lab, including the Finance drive mapping |
| Workstation secure channel | True |
| Network connectivity to domain controller | True |
| DNS resolution | DT-DC01.ducetech.test → 192.168.50.10 |
| SMB connectivity (TCP 445) | True |
| SYSVOL access | True |
| James Carter's Finance access | Allowed; file content verified |
| James Carter's former IT and temporary HR access | Denied in respective post-change tests |

| Department security group | Direct member count |
|---|---:|
| GG-Finance-Users | 11 |
| GG-HR-Users | 10 |
| GG-IT-Users | 9 |
| GG-Operations-Users | 10 |
| GG-Sales-Users | 10 |
| **Total memberships** | **50** |

The counts reflect James Carter's transfer from IT to Finance, not additional employee creation.

![Final departmental group membership](../Screenshots/105A-Departmental-Membership-Final-Validation.png)

![Final workstation validation](../Screenshots/106-Workstation-Final-Validation.png)

## Supporting evidence

| Capture | What it verifies |
|---|---|
| [94 — Read-only SMB access denied](../Screenshots/94-SMB-ReadOnly-Access-Denied.png) | IT directory listing succeeds but file creation is denied |
| [95 — SMB write access restored](../Screenshots/95-SMB-Write-Access-Restored.png) | File creation, write and read succeed as the standard employee |
| [96 — Department transfer verified](../Screenshots/96-Department-Transfer-Verification.png) | Finance file write/read succeeds; former IT share access is denied |
| [97 — Manual Finance drive](../Screenshots/97-Finance-Mapped-Network-Drive.png) | File Explorer shows F: and the transfer test file |
| [98 — Automated mapping](../Screenshots/98-GPO-Automated-Drive-Mapping.png) | F: present and file read after policy application; local group listing still stale |
| [98A — Drive mapping configuration](../Screenshots/98A-GPO-Drive-Mapping-Configuration.png) | Initial mapping preference settings |
| [99 — Refreshed security token](../Screenshots/99-Security-Token-Refresh-Verified.png) | Finance group memberships and mapped drive after new logon |
| [100A — Policy refresh](../Screenshots/100A-GPO-Policy-Refresh.png) | Successful policy refresh and resultant policy query |
| [100B — Disabled GPO link](../Screenshots/100B-GPO-Drive-Mapping-Disabled.png) | Drive mapping GPO excluded; Control Panel policy still applied |
| [100C — Missing drive](../Screenshots/100C-GPO-Mapped-Drive-Missing.png) | No mapped drives in `net use` |
| [101A — GPO restored](../Screenshots/101A-GPO-Drive-Mapping-Restored.png) | Finance drive mapping GPO applied again |
| [101B — Finance drive restored](../Screenshots/101B-Finance-Drive-Access-Verified.png) | F: present; file read successful |
| [102 — Excessive HR access](../Screenshots/102-Unauthorized-HR-Access-Confirmed.png) | Both Finance and HR paths accessible during the controlled scenario |
| [103A — Group membership root cause](../Screenshots/103A-Unauthorized-Access-Root-Cause.png) | Incorrect HR group and its domain-local nesting |
| [103B — HR share and NTFS permissions](../Screenshots/103B-HR-SMB-NTFS-Permissions.png) | Intended resource permissions remained correctly configured |
| [105A — Department membership](../Screenshots/105A-Departmental-Membership-Final-Validation.png) | Five departmental membership counts |
| [105B — Department shares](../Screenshots/105B-Departmental-Shares-Final-Validation.png) | All five SMB shares and local paths |
| [106 — Workstation validation](../Screenshots/106-Workstation-Final-Validation.png) | Secure channel, network, DNS, TCP 445 and SYSVOL |

The remaining scenario details and test results are recorded from the observed PowerShell session output in [Troubleshooting.md](Troubleshooting.md). Screenshots 93 and 104 were not available for publication; no links or substitute evidence have been fabricated. The published images are PNG conversions of the supplied captures.

## Technologies and skills

Active Directory, AGDLP, SMB, NTFS ACLs, least privilege, Group Policy Preferences, network drive mapping, user security tokens, PowerShell, DNS, DHCP, domain trust troubleshooting, and functional verification.

## Supporting documentation

- [Troubleshooting and Incident Analysis](Troubleshooting.md)
- [PowerShell Command Reference](PowerShell-Commands.md)
- [Return to Enterprise Infrastructure Lab](../README.md)

## Key takeaway

Determine scope, isolate the failing layer, apply the smallest authorized change, verify both intended and unintended access, and document the result. A missing drive is not necessarily a permissions problem, and excessive access is not necessarily caused by incorrect folder permissions.

All scenarios were performed in an independent training lab. The final checks establish operational connectivity and the tested access outcomes, not a comprehensive operating system security or integrity certification. The Phase 08 Cryptographic Services/component-store issue remains open.
