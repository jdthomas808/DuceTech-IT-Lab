# Phase 05 — PowerShell and Network Command Reference

## Overview

This reference documents PowerShell and Windows network
diagnostic commands used during DHCP deployment,
configuration verification, reservation testing,
and controlled service outage recovery.

## Execution Environments

| Machine | VMware VM | Application | Privileges |
|---|---|---|---|
| DT-DC01 | DT-DC01 | Windows PowerShell | Administrator |
| DT-WS01 | Windows11-Lab | Command Prompt | Administrator for release and renewal |

Administrative privileges are not required for most
read-only client diagnostic commands.

---

## 1. Infrastructure Readiness Verification

### Verify Machine Identity

```powershell
hostname
```

Purpose: Confirm the hostname of the current machine
before executing administrative commands.

Expected server result: DT-DC01

Expected workstation result: DT-WS01

### Verify Existing Infrastructure Services

```powershell
Get-Service NTDS, DNS
```

Purpose: Confirm that Active Directory Domain Services
and DNS are running before DHCP deployment.

### Inspect Network Configuration

```cmd
ipconfig /all
```

Purpose: Display detailed network adapter configuration,
including IP addresses, subnet masks, DHCP status,
DNS servers, MAC addresses, and lease information.

---

## 2. DHCP Installation Verification

Execution environment: DT-DC01, elevated PowerShell.

```powershell
Get-WindowsFeature DHCP
```

Purpose: Verify that the DHCP Server role is installed.

Expected installation state: Installed.

The DHCP role was installed through Server Manager.
PowerShell was used to verify installation.

---

## 3. DHCP Service Management

### Restart DHCP Service

```powershell
Restart-Service DHCPServer
```

Purpose: Restart the DHCP Server service following
post-installation configuration.

### Verify Service Status

```powershell
Get-Service DHCPServer
```

Purpose: Retrieve the current operational status
of the DHCP Server service.

Expected normal status: Running.

### Verify Active Directory Authorization

```powershell
Get-DhcpServerInDC
```

Purpose: Retrieve DHCP servers authorized in
Active Directory.

Verified authorized server:

| Property | Value |
|---|---|
| IP Address | 192.168.50.10 |
| DNS Name | dt-dc01.ducetech.test |

---

## 4. DHCP Scope Verification

Execution environment: DT-DC01, elevated PowerShell.

```powershell
Get-DhcpServerv4Scope
```

Purpose: Retrieve configured IPv4 DHCP scopes.

### Verified Configuration

| Property | Value |
|---|---|
| Scope ID | 192.168.50.0 |
| Scope Name | DuceTech-LAN |
| State | Active |
| Subnet Mask | 255.255.255.0 |
| Start Range | 192.168.50.100 |
| End Range | 192.168.50.200 |
| Lease Duration | 8 Days |

### Verify DHCP Scope Options

```powershell
Get-DhcpServerv4OptionValue -ScopeId 192.168.50.0
```

Purpose: Retrieve DHCP options configured for
the specified IPv4 scope.

| Option | Configuration |
|---|---|
| 006 - DNS Servers | 192.168.50.10 |
| 015 - DNS Domain Name | ducetech.test |
| 051 - Lease Duration | 691200 Seconds |

No default gateway was configured because the
lab operates on an isolated VMware LAN segment.

---

## 5. DHCP Reservation Verification

Execution environment: DT-DC01, elevated PowerShell.

```powershell
Get-DhcpServerv4Reservation -ScopeId 192.168.50.0
```

Purpose: Retrieve reserved IPv4 addresses and their
associated client identifiers.

### Command Breakdown

| Component | Function |
|---|---|
| Get | Retrieve information |
| DhcpServerv4Reservation | IPv4 reservation records |
| -ScopeId | Specify the target DHCP scope |
| 192.168.50.0 | DuceTech network identifier |

### Verified Reservation

| Property | Value |
|---|---|
| Reserved Address | 192.168.50.100 |
| Client Identifier | 00-0C-29-5D-84-22 |
| Client | DT-WS01.ducetech.test |
| Type | DHCP |

The reservation was created through DHCP Manager
by converting the workstation's existing lease.

---

## 6. Workstation DHCP Lease Management

Execution environment: Windows11-Lab (DT-WS01),
elevated Command Prompt.

### Release the Current DHCP Address

```cmd
ipconfig /release
```

Purpose: Release the workstation's existing
DHCP-assigned IPv4 configuration.

Expected behavior: Temporary loss of normal
IPv4 network connectivity.

### Renew DHCP Configuration

```cmd
ipconfig /renew
```

Purpose: Request or renew IPv4 network configuration
from an available DHCP server.

### Verify Assigned Configuration

```cmd
ipconfig /all
```

Verified results:

| Property | Value |
|---|---|
| DHCP Enabled | Yes |
| IPv4 Address | 192.168.50.100 |
| Subnet Mask | 255.255.255.0 |
| DHCP Server | 192.168.50.10 |
| DNS Server | 192.168.50.10 |
| DNS Domain | ducetech.test |

The workstation successfully reacquired its
reserved IP address.

### Operational Precaution

The release command should not be executed on
a statically configured server or through a remote
session without considering connectivity loss.

During reservation testing, the command was initially
executed on DT-DC01 and failed because the server
uses static IPv4 addressing.

The issue was resolved by confirming the hostname
and switching to the correct workstation.

---

## 7. Network Connectivity Verification

Execution environment: Windows11-Lab (DT-WS01),
Command Prompt.

### Test IPv4 Reachability

```cmd
ping 192.168.50.10
```

Purpose: Test ICMP connectivity between the
workstation and domain controller.

Verified result: Four replies with 0% packet loss.

A failed ping does not always indicate that a
destination is unavailable because ICMP may be blocked.

### Test DNS Resolution

```cmd
nslookup DT-DC01.ducetech.test
```

Purpose: Verify that the internal DNS server
correctly resolves the domain controller's hostname.

Verified result: 192.168.50.10.

### Test Domain Controller Discovery

```cmd
nltest /dsgetdc:ducetech.test
```

Purpose: Verify that Windows can locate a domain
controller for the specified Active Directory domain.

Verified result: DT-DC01.ducetech.test.

Domain controller discovery was successfully tested
after the initial DHCP migration.

---

## 8. Controlled DHCP Outage Simulation

Execution environment: DT-DC01, elevated PowerShell.

```powershell
Stop-Service DHCPServer
Get-Service DHCPServer
```

Purpose: Intentionally stop DHCP within the isolated
lab and verify the resulting service status.

Verified status: Stopped.

### Reproduce Client Address Assignment Failure

Execution environment: Windows11-Lab (DT-WS01),
elevated Command Prompt.

```cmd
hostname
ipconfig /release
ipconfig /renew
ipconfig /all
```

Observed results:

- DHCP renewal timed out.
- Windows assigned an APIPA address.
- Normal DHCP-provided network settings were unavailable.

| Property | Observed Value |
|---|---|
| APIPA Address | 169.254.68.123 |
| Subnet Mask | 255.255.0.0 |
| DHCP Enabled | Yes |
| Renewal Status | Failed |

---

## 9. DHCP Service Restoration

Execution environment: DT-DC01, elevated PowerShell.

```powershell
hostname
Start-Service DHCPServer
Get-Service DHCPServer
```

Purpose: Restore DHCP availability and verify
that the service is operational.

Verified status: Running.

PowerShell displayed temporary startup warnings
while waiting for the service to start.

The final service status confirmed successful restoration.

### Client Recovery

Execution environment: Windows11-Lab (DT-WS01),
elevated Command Prompt.

```cmd
hostname
ipconfig /renew
ipconfig /all
ping 192.168.50.10
nslookup DT-DC01.ducetech.test
```

### Verified Recovery Results

| Test | Result |
|---|---|
| DHCP Renewal | Successful |
| IPv4 Address | 192.168.50.100 |
| DHCP Server | 192.168.50.10 |
| DNS Server | 192.168.50.10 |
| Packet Loss | 0% |
| DNS Resolution | Successful |

---

## 10. Quick Troubleshooting Command Reference

| Command | Diagnostic Purpose |
|---|---|
| hostname | Confirm current machine |
| ipconfig /all | Inspect network configuration |
| ipconfig /release | Release DHCP address |
| ipconfig /renew | Request or renew DHCP configuration |
| ping | Test ICMP reachability |
| nslookup | Test DNS resolution |
| nltest /dsgetdc | Locate a domain controller |
| Get-WindowsFeature | Verify server role installation |
| Get-Service | Inspect service status |
| Get-DhcpServerInDC | Verify DHCP authorization |
| Get-DhcpServerv4Scope | Inspect IPv4 scopes |
| Get-DhcpServerv4OptionValue | Inspect DHCP options |
| Get-DhcpServerv4Reservation | Inspect reserved addresses |
| Stop-Service | Stop a Windows service |
| Start-Service | Start a Windows service |
| Restart-Service | Restart a Windows service |

---

## Operational Safety

Service interruption commands were executed only
within the isolated DuceTech lab environment.

In production environments, technicians should:

- Determine the scope and impact of an outage.
- Verify the execution environment.
- Obtain appropriate administrative authorization.
- Follow change-management procedures.
- Escalate infrastructure changes when necessary.
- Verify functionality after corrective action.
- Document all changes and results.

## Verification Limitations

This reference documents commands executed during
Phase 05 rather than a fully automated deployment script.

DHCP installation, scope creation, reservation creation,
and client adapter configuration were performed through
graphical administration tools.

Post-outage verification confirmed IPv4 connectivity
and DNS resolution. Domain authentication and file-share
access were not independently retested after recovery.

## Command Execution Evidence

| Verification | Screenshot |
|---|---|
| Original Workstation Identity | [View Evidence](../Screenshots/58A-PreDHCP-Workstation-Identity.png) |
| Original Workstation IP Configuration | [View Evidence](../Screenshots/58B-PreDHCP-Workstation-IP-Configuration.png) |
| Baseline Connectivity | [View Evidence](../Screenshots/58C-PreDHCP-Workstation-Connectivity.png) |
| DHCP Installation | [View Evidence](../Screenshots/60-DHCP-PowerShell-Installation-Verification.png) |
| DHCP Authorization | [View Evidence](../Screenshots/62-DHCP-Service-And-Authorization-Verification.png) |
| Scope and Options | [View Evidence](../Screenshots/67-DHCP-Scope-And-Options-Verification.png) |
| Reservation Verification | [View Evidence](../Screenshots/73-DHCP-PowerShell-Reservation-Verification.png) |
| Release and Renewal | [View Evidence](../Screenshots/74A-DHCP-Client-Release-And-Renewal.png) |
| DHCP Service Interruption | [View Evidence](../Screenshots/75-DHCP-Service-Outage-Simulation.png) |
| APIPA Diagnostics | [View Evidence](../Screenshots/76B-DHCP-Client-APIPA-Diagnostics.png) |
| Service Restoration | [View Evidence](../Screenshots/77-DHCP-Service-Restoration.png) |
| Final Connectivity Verification | [View Evidence](../Screenshots/78C-PostRecovery-Connectivity-Verification.png) |

## Related Documentation

- [Phase 05 Project Overview](README.md)
- [Troubleshooting and Incident Documentation](Troubleshooting.md)
