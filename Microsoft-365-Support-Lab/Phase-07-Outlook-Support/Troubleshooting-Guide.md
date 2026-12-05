# Outlook & Microsoft 365 — Help Desk Troubleshooting Guide

## Overview

This guide establishes a structured approach to diagnosing common Outlook issues encountered in end-user support environments.

## Standard Troubleshooting Methodology

1. Gather information.
2. Determine the scope of the issue.
3. Investigate potential causes.
4. Implement the least disruptive resolution.
5. Verify functionality with the user.
6. Document findings and escalate when necessary.

## 01 — Outlook Unable to Send or Receive Emails

### Investigation

- Determine whether one or multiple users are affected.
- Identify when the issue began.
- Verify network connectivity.
- Check Outlook connection status.
- Inspect the Outbox for queued messages.
- Verify mailbox storage availability.
- Compare desktop Outlook functionality with webmail.

### Resolution

- Restore network connectivity if necessary.
- Restart Outlook.
- Verify account authentication.
- Allow queued messages to synchronize.
- Escalate potential service-side issues.

### Verification

- Confirm the Outbox is cleared.
- Verify outbound and inbound mail delivery.
- Confirm functionality with the affected user.

## 02 — Outlook Application Will Not Open

### Investigation

- Identify error messages and recent system changes.
- Determine whether Outlook is running in Task Manager.
- Check whether webmail remains accessible.
- Review available system resources and application updates.

### Resolution

Apply the least disruptive option first:

1. Restart the application.
2. Terminate an unresponsive process using Task Manager.
3. Restart the workstation if necessary.
4. Repair the application.
5. Reset the application when appropriate.
6. Reinstall or escalate if necessary.

> Classic Outlook supports Safe Mode and COM add-in troubleshooting. These procedures do not apply directly to New Outlook.

## 03 — Missing Incoming Email

### Investigation

- Obtain the sender, subject, and expected delivery time.
- Search across mailbox folders.
- Inspect Junk Email.
- Check Focused and Other inbox categories.
- Inspect Archive and Deleted Items.
- Review mailbox rules and filters.
- Compare desktop Outlook with webmail.

### Resolution

- Recover incorrectly categorized or moved messages.
- Correct inappropriate mailbox rules when authorized.
- Investigate synchronization issues.
- Escalate unresolved delivery failures for administrative investigation.

## 04 — Authentication Failure

### Investigation

- Verify the correct account is being used.
- Identify the authentication error.
- Confirm network connectivity.
- Test authentication through webmail.
- Check available authentication methods.
- Determine whether the issue is application-specific.

### Resolution

- Use an approved alternative authentication method.
- Resolve conflicting browser sessions.
- Verify account eligibility and licensing where applicable.
- Follow organizational identity verification procedures.
- Escalate unresolved MFA or account access issues.

## 05 — Network and DNS Troubleshooting

| Command | Purpose |
|---|---|
| ipconfig /all | Inspect network configuration |
| ipconfig /renew | Request a DHCP lease |
| ping | Test IP reachability |
| nslookup | Investigate DNS resolution |
| Test-NetConnection | Test network and TCP port connectivity |

### Lab Network Reference

| IP Address | Device or Service |
|---|---|
| 192.168.50.10 | DT-DC01 — Internal DNS and DHCP server |
| 192.168.50.100 | DT-WS01 — Internal network adapter |
| 192.168.243.130 | DT-WS01 — NAT network adapter |
| 192.168.243.2 | VMware NAT gateway and DNS proxy |
| 192.168.243.254 | VMware DHCP server |
| 8.8.8.8 | Google public DNS server |

## Troubleshooting Decision Tree

```mermaid
flowchart TD
    A[User Reports Outlook Issue] --> B[Gather Information and Determine Scope]
    B --> C{Network Connectivity Available?}
    C -->|No| D[Investigate Network Connectivity]
    C -->|Yes| E{Webmail Functional?}
    E -->|Yes| F[Investigate Desktop Application]
    E -->|No| G[Investigate Authentication or Service Issues]
    D --> H[Apply Appropriate Resolution]
    F --> H
    G --> H
    H --> I{Functionality Restored?}
    I -->|Yes| J[Verify and Document]
    I -->|No| K[Escalate with Diagnostic Findings]
```

## Application Recovery Reference

| Action | Purpose | Impact |
|---|---|---|
| Restart | Resolve temporary application issues | Low |
| End Task | Terminate an unresponsive process | Unsaved work may be lost |
| Repair | Attempt application repair | Generally preserves application data |
| Reset | Restore local application defaults | Local settings and data may be cleared |
| Reinstall | Replace application installation | May require reconfiguration |

## Documentation Standards

Every support ticket should include:

- Reported issue
- Affected user and device
- Scope and business impact
- Diagnostic steps performed
- Observed results
- Identified or suspected root cause
- Resolution applied
- Verification results
- Escalation details when applicable

## Lab Validation

The following procedures were executed within the DuceTech lab:

- Outlook configuration and authentication
- Inbound and outbound mail verification
- Network connectivity failure simulation
- Outbox investigation
- Automatic mail delivery following connectivity restoration
- Task Manager application recovery
- DHCP and DNS diagnostics

Missing-email troubleshooting, application Repair, Reset, and Reinstallation were reviewed conceptually rather than executed.

Enterprise Exchange Online administration and message tracing remain future learning objectives.

---

**DuceTech IT Lab | Outlook Support Reference Guide**
