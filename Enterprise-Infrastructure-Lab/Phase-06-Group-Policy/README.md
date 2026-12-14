# Phase 06 — Group Policy Management & Endpoint Security

[Infrastructure index](../README.md)

Implemented centralized user and workstation policies in a Windows Server 2025 Active Directory lab with 50 employee accounts across five departments.

## Environment

DT-DC01 provides AD DS, DNS and DHCP for ducetech.test (192.168.50.10). DT-WS01 is the domain-joined Windows 11 workstation (reserved 192.168.50.100). Administration uses GPMC, RSAT, PowerShell and Command Prompt.

## Policy implementation

| GPO | Scope | Setting | Verification |
|---|---|---|---|
| GPO-Finance-ControlPanel-Restriction | Finance user OU | Prohibit access to Control Panel and PC settings | Finance denied; IT allowed |
| GPO-Workstations-RemovableStorage-Restriction | Workstations computer OU | All Removable Storage classes: Deny all access | Applied policy and Deny_All = 1 |
| GPO-Workstations-Inactivity-Lock | Workstations computer OU | Interactive logon: Machine inactivity limit | 300 seconds configured; automatic lock observed |

Default domain policies were preserved. User and computer policy scope was verified separately. Physical removable media enforcement and post-unlock application preservation were not tested.

## Architecture

```mermaid
flowchart TD
    A["ducetech.test"] --> B["DuceTech OU"]
    B --> C["Employees OU"]
    B --> D["Workstations OU"]
    C --> E["Finance OU"]
    C --> F["IT OU"]
    E --> G["Control Panel denied"]
    F --> H["Control Panel allowed"]
    D --> I["DT-WS01"]
    I --> J["Removable storage restriction"]
    I --> K["Inactivity lock"]
```

Group Policy normally follows Local, Site, Domain and OU processing order, subject to inheritance, filtering and enforcement rules.

## Validation and recovery

- Confirmed AD DS, DNS and DHCP services, 50 accounts, basic DNS diagnostics and SYSVOL access.
- Verified Finance and IT policy isolation using standard domain accounts.
- Verified workstation computer policies with gpresult and registry queries.
- Reproduced a disabled Finance GPO link, diagnosed the filtering result and restored enforcement.
- Completed remote password administration using RSAT and verified employee authentication.
- Migrated a slow workstation VM from external USB storage to internal NVMe; verified disk chain consistency and restored domain connectivity.

## Evidence

| Evidence | File |
|---|---|
| Finance policy editor | [79](../Screenshots/79-Finance-GPO-Editor-Navigation.png) |
| Password rejection | [80](../Screenshots/80-AD-Password-Complexity-Error.png) |
| Finance restriction | [81](../Screenshots/81-Finance-GPO-Applied-Access-Denied.png) |
| IT isolation | [82](../Screenshots/82-IT-GPO-Isolation-Verified.png) |
| Removable storage configuration | [83](../Screenshots/83-Workstation-RemovableStorage-Policy-Enabled.png) |
| Removable storage registry | [85](../Screenshots/85-Workstation-RemovableStorage-Registry-Verified.png) |
| Inactivity configuration | [86](../Screenshots/86-Workstation-Inactivity-Lock-Policy-Configured.png) |
| Inactivity registry | [87](../Screenshots/87-Workstation-Inactivity-Lock-Registry-Verified.png) |
| Automatic lock | [88](../Screenshots/88-Workstation-Automatic-Lock-Enforcement.png) |
| GPO failure | [89](../Screenshots/89-Finance-GPO-Failure-Reproduced.png) |
| Link restored | [90](../Screenshots/90-Finance-GPO-Link-Restored.png) |
| Enforcement restored | [91](../Screenshots/91-Finance-GPO-Enforcement-Restored.png) |
| Host memory pressure | [INC-009 memory](../Screenshots/INC-009-Host-Memory-Pressure.png) |
| External storage contention | [INC-009 disk](../Screenshots/INC-009-External-Disk-Bottleneck.png) |

## Supporting documentation

- [Troubleshooting and incident resolution](Troubleshooting.md)
- [PowerShell and administrative commands](PowerShell-Commands.md)
- [Full implementation record](Implementation-Details.md)

Primary technical implementation and validation completed. Supplemental Help Desk assessment and deferred physical-media testing remain outstanding. These lab controls do not establish regulatory compliance.
