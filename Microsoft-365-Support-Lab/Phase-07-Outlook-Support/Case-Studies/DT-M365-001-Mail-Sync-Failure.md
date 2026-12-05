# DT-M365-001 — Outlook Mail Delivery Failure

## Incident Summary

| Field | Details |
|---|---|
| Ticket ID | DT-M365-001 |
| Category | Email / Application Support |
| Affected User | James Carter |
| Affected Device | DT-WS01 |
| Operating System | Windows 11 |
| Application | New Microsoft Outlook |
| Scope | Single workstation |
| Environment | DuceTech Enterprise Lab |
| Incident Type | Controlled fault simulation |
| Status | Resolved |

## Reported Issue

The user was unable to send email through Microsoft Outlook. The outgoing message did not appear in Sent Items or arrive in the recipient's Inbox.

## 01 — Information Gathering

- Outlook was previously functioning normally.
- Successful inbound and outbound mail delivery had been established.
- The affected workstation remained connected to the internal domain network.
- The issue occurred following a simulated loss of internet connectivity.

## 02 — Scope Determination

The issue was isolated to DT-WS01.

The workstation contained two network adapters:

| Adapter | IP Address | Function |
|---|---|---|
| Ethernet0 | 192.168.50.100 | Internal domain connectivity |
| Ethernet1 | 192.168.243.130 | External connectivity through VMware NAT |

Only the NAT adapter was intentionally disconnected.

## 03 — Investigation

The following diagnostic steps were performed:

1. Confirmed Outlook was accessible.
2. Attempted to send a test email.
3. Checked the Inbox and Sent Items.
4. Located the original message within the Outbox.
5. Identified the message status as Queued.
6. Correlated the delivery failure with the disconnected NAT adapter.

## 04 — Root Cause

The workstation lost internet connectivity after its VMware NAT adapter was intentionally disconnected.

Outlook retained the outgoing message in the Outbox because it could not communicate with the remote mail service.

No evidence indicated application corruption or invalid account credentials.

## 05 — Resolution

1. Accessed VMware virtual machine settings.
2. Selected Network Adapter 2.
3. Restored the adapter's connected state.
4. Returned to Outlook.
5. Allowed the application to synchronize automatically.

The original message was not manually resent.

## 06 — Verification

- Outlook regained access to the remote mail service.
- The original queued email was successfully received.
- Automatic mail delivery recovery was demonstrated.
- No application reset or reinstallation was required.

## Incident Workflow

```mermaid
flowchart TD
    A[Email Delivery Failure] --> B[Determine Scope]
    B --> C[Inspect Outlook Mail Folders]
    C --> D[Identify Queued Message]
    D --> E[Investigate Network Connectivity]
    E --> F[Identify Disconnected NAT Adapter]
    F --> G[Restore Network Connectivity]
    G --> H{Original Message Delivered?}
    H -->|Yes| I[Verify and Document Resolution]
    H -->|No| J[Continue Diagnostics or Escalate]
```

## Screenshot Evidence

### Healthy Application Baseline

![Healthy Outlook Baseline](../Screenshots/01-Outlook-VM-Baseline-Verified.png)

### Observed Mail Delivery Failure

![Queued Outlook Message](../Screenshots/04-Outlook-Offline-Message-Queued.png)

### Successful Recovery

![Restored Mail Delivery](../Screenshots/05-Outlook-Mail-Flow-Restored.png)

## Lessons Learned

- Application symptoms can originate from underlying network failures.
- Establishing a healthy baseline helps isolate subsequent faults.
- The Outbox provides useful evidence of pending outbound messages.
- Restoring connectivity can resolve queued mail without application repair.
- Troubleshooting should prioritize the least disruptive resolution.
- Successful resolution must be verified before closing an incident.

## Technical Skills Demonstrated

- Outlook mail flow troubleshooting
- Network fault isolation
- VMware virtual network administration
- Outbox investigation
- Application synchronization verification
- Incident documentation
- Structured Help Desk troubleshooting

## Environment Limitations

This incident was reproduced using a personal Outlook.com test mailbox within a domain-joined Windows 11 virtual machine.

Enterprise Exchange Online administration and server-side message tracing were outside the scope of this exercise.

---

**DuceTech IT Lab | Incident DT-M365-001**

**Final Status: Resolved**
