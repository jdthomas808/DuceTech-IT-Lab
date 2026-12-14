# Phase 06 — Troubleshooting and Incident Resolution

[Return to Phase 06](README.md)

## DT-GPO-001 — Disabled Finance policy link

**Scope:** Finance user on DT-WS01; controlled lab fault.

- Symptom: Control Panel opened despite the configured restriction.
- Diagnosis: Confirmed user identity, Finance OU placement and domain connectivity. User policy refresh succeeded, but gpresult reported `Filtering: Disabled (Link)`.
- Cause: The existing GPO link was disabled.
- Resolution: Re-enabled the link in GPMC on DT-DC01, refreshed user policy on DT-WS01 and confirmed the GPO appeared under applied policies.
- Verification: Control Panel access was denied again.

A successful policy refresh does not prove that a particular GPO applied.

[Failure evidence](../Screenshots/89-Finance-GPO-Failure-Reproduced.png) · [Link restored](../Screenshots/90-Finance-GPO-Link-Restored.png) · [Enforcement restored](../Screenshots/91-Finance-GPO-Enforcement-Restored.png)

## Employee password administration

A temporary password was rejected by domain password policy during Finance testing. The exact violated requirement was not isolated. The Active Directory module was available through RSAT on DT-WS01.

A password reset using secure input was completed, followed by the change-password-at-logon requirement. Account status and successful employee authentication were verified. Setting pwdLastSet to zero alone does not reset a password.

[Password rejection evidence](../Screenshots/80-AD-Password-Complexity-Error.png)

## INC-009 — Workstation performance degradation

**Scope:** Physical VMware host and Windows11-Lab (DT-WS01).

| Diagnostic | Observation |
|---|---|
| Host CPU | Approximately 12–13% |
| Host memory | 94% utilization |
| External USB disk | 100% active time, 620 ms response |
| Internal NVMe | Approximately 1% activity |

The measurements supported storage contention and memory pressure as contributing factors; physical disk failure was not established.

The VM was shut down and migrated to internal NVMe storage using Robocopy. All 27 files transferred with zero failures or mismatches, approximately 153 GiB in 34 minutes. The active disk chain was checked for consistency before startup. Original files were retained for recovery.

Responsiveness improved during subsequent operation; no quantitative post-migration benchmark was recorded.

[Memory evidence](../Screenshots/INC-009-Host-Memory-Pressure.png) · [Storage evidence](../Screenshots/INC-009-External-Disk-Bottleneck.png)

### Post-migration network recovery

DT-WS01 initially had an APIPA address on its isolated domain adapter. DT-DC01 was powered off. Starting the domain controller and renewing the workstation DHCP lease restored 192.168.50.100. DNS, domain discovery, SYSVOL access and Group Policy reporting were verified.

No VMware network reconfiguration was required.

## Verification boundaries

Removable storage policy application and registry configuration were verified; physical media testing was deferred. Automatic workstation locking was observed, but post-unlock application session preservation was not separately verified.

See [administrative commands](PowerShell-Commands.md) for diagnostic references.
