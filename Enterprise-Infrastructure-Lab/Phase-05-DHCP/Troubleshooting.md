# Phase 05 — Troubleshooting and Incident Documentation

## Overview

This document records administrative, configuration,
and network connectivity incidents encountered during
Phase 05 of the DuceTech enterprise infrastructure lab.

Each incident follows a structured troubleshooting
methodology:

1. Identify the problem.
2. Gather diagnostic information.
3. Determine the probable cause.
4. Implement an appropriate solution.
5. Verify functionality.
6. Document the resolution.

---

## INC-007 — Administrator Credential Rejection

### Reported Issue

Administrator credentials were requested when attempting
to modify the workstation's IPv4 network configuration.

### Environment

- VMware VM: Windows11-Lab
- Windows hostname: DT-WS01
- Application: Network Connections
- Security mechanism: User Account Control (UAC)

### Observed Symptoms

- Administrative authentication was required.
- The Microsoft-linked administrator account was displayed.
- Entered credentials were rejected.
- Network configuration changes could not proceed.

### Investigation

Identified that the original workstation administrator
account was associated with a Microsoft account.

The Windows profile directory name was not treated as
a verified authentication username.

### Resolution

Used the existing authorized domain administrator
account to complete the network configuration.

Account: DUCETECH\Administrator

No password resets or account permission modifications
were required.

### Root Cause

Administrative authentication was unsuccessful using
the original account.

The exact reason for the credential rejection was
not independently confirmed.

### Verification

Successfully accessed IPv4 properties and configured
automatic IP and DNS addressing.

### Lessons Learned

- Distinguish Windows profile names from login identities.
- Verify account context before administrative operations.
- Use authorized administrative credentials.
- Avoid unnecessary password resets or permission changes.
- Maintain least-privilege principles.

**Status: Resolved through an authorized alternative account.**

---

## INC-008 — DHCP Release Command Failure

### Reported Issue

The IP release command failed during DHCP reservation
testing.

### Error Message

> The operation failed as no adapter is in the state
> permissible for this operation.

### Diagnostic Commands

```cmd
hostname
ipconfig /all
```

### Investigation Results

| Property | Observed Value |
|---|---|
| Hostname | DT-DC01 |
| IPv4 Address | 192.168.50.10 |
| DHCP Enabled | No |
| Address Assignment | Static |

### Root Cause

The command was executed on the domain controller
instead of the intended DHCP-enabled workstation.

DT-DC01 uses a static IP address and therefore had
no DHCP-assigned IPv4 lease to release.

### Resolution

Switched to the correct VMware virtual machine,
Windows11-Lab, and verified its hostname as DT-WS01.

Executed the following commands from an elevated
Command Prompt:

```cmd
hostname
ipconfig /release
ipconfig /renew
ipconfig /all
```

### Verification

- Existing DHCP address successfully released.
- DHCP renewal completed successfully.
- Reserved address 192.168.50.100 was reacquired.
- Internal DNS configuration remained correct.

No server configuration changes were necessary.

### Lessons Learned

- Verify the execution environment before troubleshooting.
- Understand the difference between static and dynamic IPs.
- Interpret error messages within their operational context.
- Avoid unnecessary infrastructure changes.

**Status: Resolved.**

---

## DT-008 — DHCP Service Outage and APIPA Recovery

### Incident Classification

- Category: Network Connectivity
- Subcategory: DHCP Address Assignment
- Incident Type: Controlled Lab Outage
- Affected Device: DT-WS01
- Affected Service: DHCP Server

### Reported Issue

A workstation was unable to obtain a valid IPv4 address
from the organization's DHCP server.

### Baseline Configuration

| Property | Normal Configuration |
|---|---|
| Workstation | DT-WS01 |
| IPv4 Address | 192.168.50.100 |
| Subnet Mask | 255.255.255.0 |
| DHCP Server | 192.168.50.10 |
| DNS Server | 192.168.50.10 |
| Address Assignment | DHCP Reservation |

### Controlled Failure Simulation

The DHCP Server service was intentionally stopped
on DT-DC01 using elevated Windows PowerShell.

```powershell
Stop-Service DHCPServer
Get-Service DHCPServer
```

The service status was verified as Stopped.

The workstation's existing DHCP address was then
released, followed by an attempted renewal.

```cmd
ipconfig /release
ipconfig /renew
ipconfig /all
```

### Error Message

> An error occurred while renewing interface Ethernet0:
> unable to contact your DHCP server.
> Request has timed out.

### Diagnostic Findings

| Property | Observed Value |
|---|---|
| DHCP Enabled | Yes |
| IPv4 Address | 169.254.68.123 |
| Subnet Mask | 255.255.0.0 |
| Address Type | APIPA |
| DHCP Renewal | Failed |
| Expected DNS Configuration | Unavailable |
| DHCP Server Service | Stopped |

### Root Cause

The DHCP Server service was intentionally unavailable,
preventing the workstation from obtaining a valid
DHCP lease.

Windows automatically assigned an APIPA address
after DHCP communication failed.

The workstation's automatic addressing configuration
was not the cause of the failure.

### Corrective Action

Restored the DHCP Server service on DT-DC01.

```powershell
Start-Service DHCPServer
Get-Service DHCPServer
```

Verified that the service returned to Running.

Switched to Windows11-Lab and renewed the workstation's
network configuration.

```cmd
hostname
ipconfig /renew
ipconfig /all
ping 192.168.50.10
nslookup DT-DC01.ducetech.test
```

### Post-Resolution Verification

| Verification | Result |
|---|---|
| DHCP Server Service | Running |
| DHCP Renewal | Successful |
| Restored IPv4 Address | 192.168.50.100 |
| Subnet Mask | 255.255.255.0 |
| DHCP Server | 192.168.50.10 |
| DNS Server | 192.168.50.10 |
| Ping Replies | 4/4 |
| Packet Loss | 0% |
| DNS Resolution | Successful |

### Incident Lifecycle

```mermaid
flowchart TD
    A["Normal DHCP Configuration"] --> B["DHCP Service Stopped"]
    B --> C["Client Releases Existing Address"]
    C --> D["DHCP Renewal Times Out"]
    D --> E["APIPA: 169.254.68.123"]
    E --> F["Identify DHCP Service Failure"]
    F --> G["Restore DHCP Service"]
    G --> H["Renew Client Address"]
    H --> I["Reserved IP: 192.168.50.100"]
    I --> J["Verify Connectivity and DNS"]
    J --> K["Document Resolution"]
```

### Production Troubleshooting Considerations

In a production environment, the technician should
first determine the scope and impact of the incident.

Additional investigation may include:

- Physical and wireless network connectivity.
- DHCP scope utilization.
- DHCP service availability.
- DHCP server authorization.
- VLAN and DHCP relay configuration.
- Relevant server and client event logs.
- Escalation to authorized infrastructure personnel.

Server-level changes should follow organizational
authorization and change-management procedures.

### Lessons Learned

- APIPA commonly indicates unsuccessful DHCP assignment.
- Existing valid leases may remain usable during a DHCP outage.
- DHCP renewal does not repair an unavailable DHCP service.
- Diagnose the underlying cause rather than repeatedly
  attempting the same corrective action.
- Verify functionality from the affected client's perspective.
- Document symptoms, root cause, resolution, and verification.

### Verification Limitations

Testing was performed on one representative workstation
within an isolated VMware network.

Post-recovery testing confirmed IPv4 connectivity and
DNS resolution. Domain authentication and departmental
file-share access were not independently retested.

**Status: Resolved.**

---

## Troubleshooting Evidence

### INC-008 — Successful Command Execution on Correct Workstation

![Release and Renewal](../Screenshots/74A-DHCP-Client-Release-And-Renewal.png)

### DT-008 — DHCP Service Outage

![Stopped DHCP Service](../Screenshots/75-DHCP-Service-Outage-Simulation.png)

### DHCP Renewal Failure

![Renewal Timeout](../Screenshots/76A-DHCP-Client-Renewal-Failure.png)

### APIPA Address Assignment

![APIPA Diagnostics](../Screenshots/76B-DHCP-Client-APIPA-Diagnostics.png)

### DHCP Service Restoration

![Service Restoration](../Screenshots/77-DHCP-Service-Restoration.png)

### Client Recovery

![Successful Renewal](../Screenshots/78A-DHCP-Client-Recovery.png)

![Restored IP Configuration](../Screenshots/78B-PostRecovery-IP-Verification.png)

![Restored Network and DNS Connectivity](../Screenshots/78C-PostRecovery-Connectivity-Verification.png)

## Incident Summary

| Incident | Category | Resolution |
|---|---|---|
| INC-007 | Administrative Authentication | Authorized alternative account |
| INC-008 | Execution Environment | Correct workstation selected |
| DT-008 | DHCP Service Availability | Service restored and client renewed |

## Professional Competencies Demonstrated

- Structured troubleshooting
- Administrative access management
- Windows network diagnostics
- DHCP and APIPA troubleshooting
- PowerShell service management
- Root cause analysis
- Service restoration
- Post-resolution verification
- Technical incident documentation
