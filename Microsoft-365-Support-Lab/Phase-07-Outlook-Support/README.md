# Phase 07 — Microsoft 365 & Outlook Support

## Project Overview

This phase of the DuceTech IT Lab focuses on end-user email support, Outlook configuration, authentication, mail flow verification, application recovery, and network-related synchronization issues within a domain-joined Windows environment.

The objective is to develop practical troubleshooting skills applicable to enterprise Help Desk and Desktop Support operations.

## Lab Environment

| Component | Configuration |
|---|---|
| Hypervisor | VMware Workstation |
| Domain Controller | DT-DC01 |
| Server OS | Windows Server 2025 |
| Client Workstation | DT-WS01 |
| Client OS | Windows 11 |
| Active Directory Domain | ducetech.test |
| Domain User | James Carter |
| Email Application | New Microsoft Outlook |
| Mailbox | Dedicated Outlook.com test account |
| Internal Network | 192.168.50.0/24 |
| External Network | VMware NAT — 192.168.243.0/24 |

> A dedicated personal Outlook.com mailbox was used to practice end-user support workflows. This environment does not include enterprise Exchange Online administration.

## Learning Objectives

- Configure Outlook on a domain-joined workstation.
- Troubleshoot authentication and connectivity issues.
- Verify inbound and outbound email delivery.
- Identify network-related synchronization failures.
- Investigate queued messages within the Outbox.
- Restore connectivity and verify automatic mail delivery.
- Perform application recovery using Task Manager.
- Understand application Repair, Reset, and Reinstallation.
- Apply structured Help Desk troubleshooting methodology.
- Document technical findings and resolutions.

## Network Architecture

```mermaid
flowchart TD
    Internet[Internet]
    NAT[VMware NAT Gateway]
    DC[DT-DC01 - AD DS / DNS / DHCP]
    LAN[DuceTech Internal LAN]
    NIC1[Ethernet0 - Internal Network]
    NIC2[Ethernet1 - External Network]
    WS[DT-WS01 - Windows 11]
    Outlook[Microsoft Outlook]

    Internet <--> NAT
    NAT <--> NIC2
    DC <--> LAN
    LAN <--> NIC1
    NIC1 <--> WS
    NIC2 <--> WS
    WS <--> Outlook
```

## Practical Exercises

### 01 — Outlook Configuration and Authentication

- Configured Outlook on DT-WS01.
- Investigated a passkey authentication failure.
- Successfully authenticated and accessed the test mailbox.
- Verified existing mailbox content and application functionality.

### 02 — Baseline Mail Flow Verification

- Composed and transmitted a test email.
- Confirmed outbound delivery in Sent Items.
- Confirmed inbound delivery in the Inbox.
- Established a healthy application baseline before fault simulation.

### 03 — Network Connectivity Failure

- Simulated internet connectivity loss by disconnecting the NAT adapter.
- Maintained internal Active Directory network connectivity.
- Attempted outbound email delivery.
- Identified the queued message within the Outbox.
- Restored network connectivity.
- Verified automatic delivery of the original queued message.

### 04 — Application Recovery

- Located the Outlook process using Windows Task Manager.
- Terminated the application to practice forced process recovery.
- Relaunched Outlook.
- Verified mailbox accessibility following application restart.
- Reviewed Repair, Reset, and Reinstallation procedures.

### 05 — Missing Email Troubleshooting

Completed a verbal troubleshooting assessment covering:

- Information gathering and scope determination.
- Mailbox searches.
- Junk Email and Archive folders.
- Focused and Other inbox categories.
- Deleted Items.
- Mailbox rules and filters.
- Webmail comparison.
- Escalation procedures.

## Troubleshooting Methodology

```mermaid
flowchart TD
    A[Gather Information] --> B[Isolate Scope]
    B --> C[Investigate Cause]
    C --> D[Implement Resolution]
    D --> E{Issue Resolved?}
    E -->|Yes| F[Verify Functionality]
    E -->|No| C
    F --> G[Document Findings]
```

## Case Studies and Documentation

| Resource | Description |
|---|---|
| [DT-M365-001](Case-Studies/DT-M365-001-Mail-Sync-Failure.md) | Network-related Outlook mail delivery failure and recovery |
| [Troubleshooting Guide](Troubleshooting-Guide.md) | Structured Outlook troubleshooting procedures |

## Screenshot Evidence

### Outlook Configuration and Baseline

![Outlook Baseline](Screenshots/01-Outlook-VM-Baseline-Verified.png)

### Outbound Mail Verification

![Outbound Mail](Screenshots/02-Outlook-Outbound-Mail-Verified.png)

### Inbound Mail Verification

![Inbound Mail](Screenshots/03-Outlook-Inbound-Mail-Verified.png)

### Queued Message During Network Outage

![Queued Message](Screenshots/04-Outlook-Offline-Message-Queued.png)

### Mail Flow Restored

![Mail Flow Recovery](Screenshots/05-Outlook-Mail-Flow-Restored.png)

### Application Recovery

![Application Recovery](Screenshots/06-Outlook-Application-Recovery-Verified.png)

## Technical Skills Demonstrated

- Windows 11 desktop support
- Microsoft Outlook configuration
- Email authentication troubleshooting
- Mail flow and synchronization troubleshooting
- TCP/IP connectivity troubleshooting
- DNS and DHCP diagnostics
- VMware virtual networking
- Windows Task Manager
- Application recovery
- Incident isolation and resolution
- Technical documentation

## Known Limitations

External DNS resolution through the isolated domain controller remains a deferred infrastructure improvement. Workstation internet connectivity was established through a separate VMware NAT adapter.

Application performance issues were observed but were not investigated during this phase.
## Project Status

**COMPLETE**

All practical exercises, incident documentation, troubleshooting guides, and supporting screenshot evidence have been completed.

Deferred infrastructure improvements are documented for future development.

---

**DuceTech IT Lab | Phase 07 — Outlook Support**

