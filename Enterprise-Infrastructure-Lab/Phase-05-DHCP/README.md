# Phase 05 — DHCP Deployment and Network Address Management

## Project Overview

Deployed and configured Dynamic Host Configuration Protocol
(DHCP) within the DuceTech enterprise infrastructure environment
to automate workstation IP addressing, centralize network
configuration, and support future network expansion.

This phase builds upon the existing Windows Server, Active
Directory, DNS, organizational unit, and security group
infrastructure established during Phases 01–04.

## Objectives

- Install and authorize the DHCP Server role.
- Configure an IPv4 scope for automatic address distribution.
- Distribute internal DNS settings through DHCP.
- Transition a domain-joined workstation from static to
  dynamic network addressing.
- Verify DHCP leases from both client and server perspectives.
- Configure and test a DHCP reservation.
- Reproduce, diagnose, and resolve a DHCP service outage.
- Verify network connectivity following service restoration.

## Infrastructure Environment

| Component | Configuration |
|---|---|
| Hypervisor | VMware Workstation |
| Server | Windows Server 2025 |
| Domain Controller | DT-DC01 |
| Server IP Address | 192.168.50.10 |
| Client VM | Windows11-Lab |
| Client Hostname | DT-WS01 |
| Client OS | Windows 11 |
| Active Directory Domain | ducetech.test |
| Network | DuceTech-LAN |
| Network ID | 192.168.50.0/24 |
| Network Type | Isolated VMware LAN Segment |

## Network Architecture

```mermaid
flowchart TD
    HOST["Physical Host - VMware Workstation"]
    HOST --> LAN["DuceTech-LAN - 192.168.50.0/24"]
    LAN --> DC["DT-DC01 - 192.168.50.10"]
    LAN --> WS["DT-WS01 - Windows11-Lab"]
    DC --> AD["Active Directory"]
    DC --> DNS["DNS Server"]
    DC --> DHCP["DHCP Server"]
    DC --> SMB["Departmental File Shares"]
    DHCP --> POOL["Address Pool: .100 - .200"]
    POOL --> WS
    WS --> IP["Reserved IP: 192.168.50.100"]
```

## DHCP Scope Configuration

| Setting | Configured Value |
|---|---|
| Scope Name | DuceTech-LAN |
| Scope ID | 192.168.50.0 |
| Subnet Mask | 255.255.255.0 |
| CIDR | /24 |
| Starting IP Address | 192.168.50.100 |
| Ending IP Address | 192.168.50.200 |
| Address Pool Capacity | 101 Addresses |
| Lease Duration | 8 Days |
| DNS Server | 192.168.50.10 |
| DNS Domain | ducetech.test |
| Default Gateway | Not Configured |
| Scope Status | Active |

The default gateway was intentionally omitted because the
environment operates on an isolated VMware LAN segment.

The domain controller retains a static IP address outside
the DHCP distribution range.

## DHCP Options

| Option | Purpose | Value |
|---|---|---|
| 006 | DNS Servers | 192.168.50.10 |
| 015 | DNS Domain Name | ducetech.test |
| 051 | Lease Duration | 691200 Seconds |

## Implementation Process

### 1. Infrastructure Readiness

Verified existing Active Directory and DNS services,
server IP configuration, workstation connectivity,
and internal DNS resolution before deployment.

### 2. DHCP Installation and Authorization

Installed the DHCP Server role through Server Manager.

Completed post-installation configuration, created DHCP
security groups, authorized the server in Active Directory,
and verified that the DHCP Server service was running.

### 3. IPv4 Scope Deployment

Created and activated the DuceTech-LAN scope with
101 addresses available within the configured range.

Verified scope configuration and DHCP options through
the graphical management console and PowerShell.

### 4. Dynamic Client Addressing

Transitioned DT-WS01 from manually configured IPv4
and DNS settings to automatic configuration.

| Property | Before | After |
|---|---|---|
| IP Address | 192.168.50.20 | 192.168.50.100 |
| Assignment | Static | DHCP |
| Subnet Mask | 255.255.255.0 | 255.255.255.0 |
| DNS Server | 192.168.50.10 | 192.168.50.10 |

Verified successful address assignment, network connectivity,
DNS resolution, and domain controller discovery.

### 5. DHCP Lease Verification

Confirmed the assigned address through both the
workstation's IP configuration and the DHCP Server's
Address Leases records.

### 6. DHCP Reservation

Converted the workstation's existing DHCP lease into
a reservation.

| Property | Configuration |
|---|---|
| Client | DT-WS01.ducetech.test |
| Reserved IP | 192.168.50.100 |
| Client Identifier | 00-0C-29-5D-84-22 |
| Assignment Method | DHCP Reservation |

Verified the reservation through PowerShell and
successfully released and reacquired the reserved address.

The workstation remains configured for automatic addressing.

## DHCP Troubleshooting Case Study

### DT-008 — DHCP Service Outage and APIPA Recovery

A controlled DHCP service outage was introduced to
reproduce a workstation network connectivity failure.

### Observed Symptoms

- DHCP renewal request timed out.
- Workstation could not obtain its normal DHCP address.
- Windows assigned an APIPA address of 169.254.68.123.
- Subnet mask changed to 255.255.0.0.
- Expected DHCP-provided DNS configuration was unavailable.

### Root Cause

The DHCP Server service was intentionally stopped on
DT-DC01 during the controlled troubleshooting exercise.

### Resolution

1. Restored the DHCP Server service.
2. Verified the service was running.
3. Renewed the workstation's DHCP configuration.
4. Confirmed recovery of the reserved IP address.
5. Verified network connectivity and DNS resolution.

### Recovery Results

| Test | Result |
|---|---|
| DHCP Service | Running |
| DHCP Renewal | Successful |
| Restored IP Address | 192.168.50.100 |
| Ping to Domain Controller | 4/4 Replies |
| Packet Loss | 0% |
| DNS Resolution | Successful |
| Incident Status | Resolved |

## Troubleshooting Workflow

```mermaid
flowchart TD
    A["Employee Reports Network Issue"] --> B["Inspect IP Configuration"]
    B --> C["169.254.x.x APIPA Detected"]
    C --> D["Check Network Connection"]
    D --> E["Attempt DHCP Renewal"]
    E --> F{"Renewal Successful?"}
    F -->|Yes| G["Verify Connectivity"]
    F -->|No| H["Investigate DHCP Availability"]
    H --> I["Identify Stopped DHCP Service"]
    I --> J["Restore DHCP Service"]
    J --> K["Renew Client IP Address"]
    K --> G
    G --> L["Document Resolution"]
```

## Technical Skills Demonstrated

- Windows Server administration
- DHCP installation and Active Directory authorization
- IPv4 scope configuration
- IP address management
- DHCP lease administration
- DHCP reservations
- DNS integration
- APIPA troubleshooting
- PowerShell service management
- Windows network diagnostics
- Root cause analysis
- Incident documentation
- Post-resolution verification

## Project Outcomes

| Metric | Result |
|---|---|
| DHCP Servers Deployed | 1 |
| Active IPv4 Scopes | 1 |
| Address Pool Capacity | 101 |
| Workstations Migrated to DHCP | 1 |
| Verified DHCP Reservations | 1 |
| Controlled DHCP Outages Resolved | 1 |
| Post-Recovery Packet Loss | 0% |

## Implementation Considerations

This environment consolidates DHCP, DNS, Active Directory,
and file services on one server to conserve lab resources.

Production environments may distribute these services
across dedicated or redundant infrastructure.

Testing was conducted on one representative workstation.
DHCP failover, multi-subnet DHCP relay, and large-scale
client deployment were outside the scope of this phase.

Post-outage verification confirmed IPv4 connectivity and
DNS resolution. Domain authentication and file-share access
were not independently retested after the outage.

## Implementation Evidence

### Infrastructure Readiness

![Server Health](../Screenshots/57A-PreDHCP-Server-Health.png)

![Server IP Configuration](../Screenshots/57B-PreDHCP-Server-IP-Configuration.png)

![Workstation DNS Verification](../Screenshots/58D-PreDHCP-Workstation-DNS-Verification.png)

### DHCP Installation and Authorization

![DHCP Role Installation](../Screenshots/59-DHCP-Server-Role-Installation.png)

![Installation Verification](../Screenshots/60-DHCP-PowerShell-Installation-Verification.png)

![DHCP Authorization](../Screenshots/61-DHCP-PostInstallation-Authorization.png)

![Service and Authorization Verification](../Screenshots/62-DHCP-Service-And-Authorization-Verification.png)

### DHCP Scope Configuration

![Address Range](../Screenshots/63-DHCP-Scope-IP-Address-Range.png)

![Lease Duration](../Screenshots/64-DHCP-Scope-Lease-Duration.png)

![DNS Configuration](../Screenshots/65-DHCP-Scope-DNS-Configuration.png)

![Active Address Pool](../Screenshots/66-DHCP-Scope-Activation-And-Address-Pool.png)

![Scope Verification](../Screenshots/67-DHCP-Scope-And-Options-Verification.png)

### Workstation Address Assignment

![Automatic Addressing](../Screenshots/68-Workstation-Automatic-IP-And-DNS-Configuration.png)

![Client DHCP Lease](../Screenshots/69-Workstation-DHCP-Lease-Verification.png)

![Network and DNS Verification](../Screenshots/70A-PostDHCP-Network-And-DNS-Verification.png)

![Domain Controller Discovery](../Screenshots/70B-PostDHCP-Domain-Controller-Discovery.png)

![Server-Side Lease](../Screenshots/71-DHCP-Server-Side-Lease-Verification.png)

### DHCP Reservation

![Workstation Reservation](../Screenshots/72-DHCP-Workstation-Reservation.png)

![Reservation Verification](../Screenshots/73-DHCP-PowerShell-Reservation-Verification.png)

![Release and Renewal](../Screenshots/74A-DHCP-Client-Release-And-Renewal.png)

![Reserved Address Verification](../Screenshots/74B-DHCP-Reserved-Address-Verification.png)

### Troubleshooting and Recovery

See the [Troubleshooting Documentation](Troubleshooting.md) for the complete DHCP outage, APIPA investigation, and service recovery evidence.

## Supporting Documentation

- [Troubleshooting and Incident Documentation](Troubleshooting.md)
- [PowerShell and Network Command Reference](PowerShell-Commands.md)

## Project Status

**Technical Implementation: Complete**

**Next Phase: Group Policy Management (GPO)**
