
# Phase 04 — Troubleshooting and Incident Documentation

## Overview

This document records technical incidents, configuration discrepancies, diagnostic procedures, corrective actions, and access management decisions encountered during Phase 04 of the DuceTech Enterprise Infrastructure Lab.

The troubleshooting methodology emphasizes evidence-based investigation, minimal configuration changes, least privilege, and independent verification.

## Incident Summary

| Incident | Description | Status |
|---|---|---|
| INC-004 | Recurring VMware clipboard integration failure | Resolved |
| INC-005 | Incorrect security group scope | Resolved |
| INC-006 | Workstation security token discrepancy | Unresolved |
| DT-007 | Unauthorized departmental resource access request | Expected security behavior |

---

## INC-004 — Recurring VMware Clipboard Integration Failure

### Affected Environment

- VMware virtual machine: Windows11-Lab
- Windows hostname: DT-WS01
- Affected account: DUCETECH\j.carter
- Account type: Standard domain user

### Reported Issue

Text copied from the physical host could not be pasted into the Windows 11 virtual machine.

A similar issue previously occurred with another domain employee account during Phase 02.

### Diagnostic Procedure

1. Opened Notepad inside the affected virtual machine.
2. Manually entered test text.
3. Copied and pasted the text within the guest operating system.
4. Confirmed that the internal Windows clipboard remained functional.
5. Identified host-to-guest clipboard integration as the affected functionality.
6. Confirmed that VMware Tools was already installed.

### Corrective Action

Restarted the Windows 11 guest operating system and signed back in using the affected domain employee account.

No VMware Tools reinstallation or virtual machine configuration changes were performed.

### Resolution Verification

Text copied from the physical host was successfully pasted into the virtual machine following the restart.

### Root Cause

Unconfirmed.

A VMware Tools user-session integration issue is a possible explanation, but additional diagnostic evidence would be required to establish the underlying cause.

### Status

Resolved — recurrence possible.

### Lessons Learned

- Isolate internal clipboard functionality from host-to-guest integration.
- Apply previously successful, low-risk corrective actions when appropriate.
- Avoid unnecessary software reinstallation.
- Distinguish symptom resolution from confirmed root cause analysis.

---

## INC-005 — Incorrect Security Group Scope

### Affected Environment

- Domain controller: DT-DC01
- Domain: ducetech.test
- Affected objects: Five departmental resource security groups

### Reported Issue

PowerShell verification revealed that all ten newly created security groups were configured with Global scope.

Five resource groups were intended to use Domain Local scope.

### Diagnostic Command

```powershell
Get-ADGroup -Filter * -SearchBase "OU=Groups,OU=DuceTech,DC=ducetech,DC=test" |
Sort-Object GroupScope, Name |
Format-Table Name, GroupScope, GroupCategory -AutoSize
```

### Diagnostic Evidence

![Incorrect Security Group Scope](../Screenshots/40A-Security-Group-Scope-Misconfiguration.png)

### Affected Groups

| Group | Incorrect Scope | Intended Scope |
|---|---|---|
| DL-IT-Share-Modify | Global | Domain Local |
| DL-HR-Share-Modify | Global | Domain Local |
| DL-Finance-Share-Modify | Global | Domain Local |
| DL-Sales-Share-Modify | Global | Domain Local |
| DL-Operations-Share-Modify | Global | Domain Local |

### Configuration Error

The affected groups had an incorrect GroupScope property.

Placing security groups inside an OU named Domain Local does not automatically configure their group scope.

The exact reason the incorrect scope was initially selected remains unconfirmed.

### Corrective Action

The existing groups were converted from Global to Universal and then from Universal to Domain Local.

```powershell
$Groups = Get-ADGroup -Filter * -SearchBase "OU=Domain Local,OU=Groups,OU=DuceTech,DC=ducetech,DC=test"

foreach ($Group in $Groups) {
    Set-ADGroup -Identity $Group -GroupScope Universal -ErrorAction Stop
    Set-ADGroup -Identity $Group -GroupScope DomainLocal -ErrorAction Stop
    Write-Host "Corrected: $($Group.Name)" -ForegroundColor Green
}
```

The correction was performed before employee memberships and group nesting were configured.

### Group Scope Conversion Workflow

```mermaid
flowchart LR
    A[Global Scope] --> B[Universal Scope]
    B --> C[Domain Local Scope]
    C --> D[Verify Group Properties]
```

### Resolution Verification

A subsequent PowerShell query confirmed:

- Five Global security groups.
- Five Domain Local security groups.
- All ten groups configured with the Security category.
- No group deletion or recreation required.

![Security Group Scope Correction](../Screenshots/40B-Security-Group-Scope-Correction.png)

### Status

Resolved.

### Lessons Learned

- Verify object properties before deploying dependent configurations.
- Organizational unit placement does not determine group scope.
- Group scope and group category are separate configuration properties.
- PowerShell enables efficient detection and correction of configuration errors.
- Group scope conversion requirements depend on existing group memberships and nesting relationships.

---

## INC-006 — Workstation Security Token Discrepancy

### Affected Environment

- VMware virtual machine: Windows11-Lab
- Windows hostname: DT-WS01
- Affected account: DUCETECH\j.carter
- Domain controller: DT-DC01

### Reported Issue

The workstation's local security token did not display the expected departmental security groups during employee access testing.

The employee was expected to have direct membership in GG-IT-Users and indirect membership in DL-IT-Share-Modify.

### Initial Diagnostic Commands

```cmd
whoami
whoami /groups | findstr /i "GG-IT DL-IT"
```

The domain identity was confirmed, but the filtered group membership query returned no matching results.

![Initial Security Token Discrepancy](../Screenshots/54A-Employee-Security-Token-Discrepancy.png)

### Authentication Refresh

The employee signed out completely and signed back in.

The full local security token was subsequently inspected.

```cmd
whoami /groups
```

The expected departmental groups remained absent from the displayed output.

![Security Token Reverification](../Screenshots/54B-Employee-Security-Token-Reverification.png)

### Server-Side Investigation

Active Directory membership was independently queried from the domain controller.

```powershell
Get-ADPrincipalGroupMembership -Identity "j.carter" |
Format-Table Name, GroupScope, GroupCategory -AutoSize

Get-ADGroupMember -Identity "DL-IT-Share-Modify" -Recursive |
Where-Object SamAccountName -eq "j.carter" |
Select-Object Name, SamAccountName
```

The server-side queries confirmed the expected Global group membership and recursive Domain Local group membership.

![Server-Side Employee Membership](../Screenshots/54C-Server-Side-Employee-Membership-Verification.png)

### Effective Network Access Verification

Despite the local token discrepancy, the employee successfully:

- Accessed the IT network share.
- Created a text document.
- Modified and saved the document.

![Authorized IT Access](../Screenshots/55-Authorized-IT-Share-Access.png)

The same employee was denied access to HR, Finance, Sales, and Operations network shares.

### Investigation Summary

| Verification | Result |
|---|---|
| Domain user identity | Confirmed |
| Server-side Global group membership | Confirmed |
| Recursive resource group membership | Confirmed |
| Expected groups in local security token | Not confirmed |
| Authorized network access | Successful |
| Unauthorized network access | Blocked |

### Root Cause

Unconfirmed.

Local interactive logon tokens and server-side network authorization are distinct contexts. Additional investigation would be required to determine why the expected Global group was absent from the workstation token.

The absence of a Domain Local group from a workstation token alone is not sufficient evidence of a configuration fault.

### Corrective Action

No additional security group or permission changes were made.

Further investigation was deferred because the representative network authorization tests produced the expected results.

### Status

Unresolved diagnostic discrepancy.

### Recommended Future Investigation

- Verify whether workstation authentication is online or cached.
- Inspect Kerberos tickets and authentication context.
- Compare local and server-side authorization information.
- Verify the workstation secure channel if indicated.
- Retest after establishing a confirmed online domain logon.

These additional diagnostic procedures were not performed during Phase 04.

### Lessons Learned

- Directory membership and local token information should be evaluated separately.
- Successful resource access does not establish that every authentication component is operating as expected.
- Avoid modifying verified configurations without evidence.
- Document unresolved observations accurately.

---

## DT-007 — Departmental Resource Access Request

### Case Type

Help Desk scenario-based troubleshooting exercise.

### Reported Issue

An IT department employee reports being unable to access the Finance network share.

### Affected Resource

`\\DT-DC01\Finance`

### Business Authorization

No approved Finance access request was provided.

### Investigation

1. Identify the reported permission-denied message.
2. Verify network connectivity and resource availability.
3. Confirm the employee's identity.
4. Review Active Directory security group memberships.
5. Compare group memberships against SMB and NTFS permissions.
6. Determine whether the requested access is authorized.

### Findings

The employee belongs to the IT department and has no approved Finance resource access.

The departmental restriction is consistent with the implemented least-privilege security model.

![Finance Access Denied](../Screenshots/56B-Unauthorized-Finance-Access.png)

### Recommended Resolution

- Explain the existing access restriction to the employee.
- Determine whether a legitimate business requirement exists.
- Route any additional access request to the designated resource owner or approver.
- Maintain existing restrictions until approval is received.
- Document findings and communicate the ticket disposition.

### Security Considerations

Help Desk technicians should not independently grant access to restricted departmental resources without appropriate authorization.

If access is approved, the assigned permissions should be limited to the specific business requirement rather than granting unnecessary departmental or administrative privileges.

### Access Request Workflow

```mermaid
flowchart TD
    A[Employee Reports Access Denied] --> B[Verify Identity and Connectivity]
    B --> C[Inspect Group Membership and Permissions]
    C --> D{Access Authorized?}
    D -->|Yes| E[Troubleshoot Technical Access Issue]
    D -->|No| F[Maintain Existing Restrictions]
    F --> G[Route Request to Designated Approver]
    E --> H[Document and Communicate Outcome]
    G --> H
```

### Status

Expected security behavior — no configuration change required.

This was a lab-based case study rather than an actual production support ticket.

---

## Additional Security Observation — Privilege Elevation

During workstation testing, Windows displayed a User Account Control prompt requesting administrative credentials.

The affected employee account was a standard domain user.

The elevation request was declined, and administrative Active Directory queries were performed from the domain controller using the authorized Administrator account.

This demonstrated the distinction between departmental resource access and administrative privileges.

---

## Troubleshooting Methodology

```mermaid
flowchart TD
    A[Identify Reported Issue] --> B[Collect Diagnostic Evidence]
    B --> C[Isolate Affected Component]
    C --> D[Determine Appropriate Corrective Action]
    D --> E[Apply Minimal Necessary Change]
    E --> F[Independently Verify Results]
    F --> G[Document Findings and Status]
```

## Phase 04 Troubleshooting Outcomes

- Restored host-to-guest clipboard functionality.
- Corrected five incorrectly configured security group scopes.
- Verified server-side employee group memberships.
- Documented an unresolved local security token discrepancy.
- Demonstrated intentional departmental access restrictions.
- Applied least-privilege and access approval principles.

---

[Return to Phase 04 Overview](README.md)
