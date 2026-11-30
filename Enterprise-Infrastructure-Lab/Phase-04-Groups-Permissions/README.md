
# Phase 04 — Security Groups, Resource Access & Permissions

## Project Overview

This phase expands the DuceTech enterprise infrastructure by implementing role-based access control (RBAC), Active Directory security group nesting, departmental file sharing, and least-privilege resource authorization.

The environment uses the AGDLP access management model to centrally manage resource permissions for 50 employee accounts across five departments.

## Project Objectives

- Implement Global and Domain Local security groups.
- Automate departmental employee group assignments.
- Implement AGDLP group nesting.
- Configure departmental NTFS permissions.
- Create and secure SMB network shares.
- Validate authorized and unauthorized resource access.
- Investigate security configuration discrepancies.
- Apply enterprise access approval and troubleshooting procedures.

## Infrastructure Environment

| Component | Configuration |
|---|---|
| Domain | ducetech.test |
| Domain Controller | DT-DC01 |
| Server Operating System | Windows Server 2025 |
| Domain Controller IP | 192.168.50.10 |
| Workstation | DT-WS01 |
| VMware Workstation VM | Windows11-Lab |
| Employee Accounts | 50 |
| Departments | 5 |
| Global Security Groups | 5 |
| Domain Local Security Groups | 5 |
| Departmental SMB Shares | 5 |

The domain controller also hosts departmental file shares for this isolated lab. A dedicated file server would generally be preferable in a production environment.

## AGDLP Architecture

AGDLP stands for Accounts, Global Groups, Domain Local Groups, and Permissions.

```mermaid
flowchart TD
    A[50 Employee Accounts]
    A --> G1[GG-IT-Users]
    A --> G2[GG-HR-Users]
    A --> G3[GG-Finance-Users]
    A --> G4[GG-Sales-Users]
    A --> G5[GG-Operations-Users]

    G1 --> D1[DL-IT-Share-Modify]
    G2 --> D2[DL-HR-Share-Modify]
    G3 --> D3[DL-Finance-Share-Modify]
    G4 --> D4[DL-Sales-Share-Modify]
    G5 --> D5[DL-Operations-Share-Modify]

    D1 --> P1[IT Share]
    D2 --> P2[HR Share]
    D3 --> P3[Finance Share]
    D4 --> P4[Sales Share]
    D5 --> P5[Operations Share]
```

Each Global group contains 10 employees from its corresponding department. Each Domain Local group contains one nested Global group and provides resource-specific authorization.

## Implementation

### 1. Infrastructure Health Verification

Following an unexpected physical host restart during Phase 03, the enterprise environment was checked before additional configuration.

Verification confirmed:

- Active Directory Domain Services running.
- DNS Server service running.
- Domain controller connectivity and DNS diagnostic tests passed.
- All 50 employee accounts retained.
- Workstation connectivity and domain controller discovery operational.

### 2. Security Group Organizational Units

A dedicated Groups OU was created with separate child OUs for Global and Domain Local security groups.

```text
ducetech.test
└── DuceTech
    ├── Employees
    │   ├── IT
    │   ├── Human Resources
    │   ├── Finance
    │   ├── Sales
    │   └── Operations
    ├── Workstations
    └── Groups
        ├── Global
        └── Domain Local
```

### 3. Security Group Configuration

| Department | Global Group | Domain Local Group |
|---|---|---|
| IT | GG-IT-Users | DL-IT-Share-Modify |
| Human Resources | GG-HR-Users | DL-HR-Share-Modify |
| Finance | GG-Finance-Users | DL-Finance-Share-Modify |
| Sales | GG-Sales-Users | DL-Sales-Share-Modify |
| Operations | GG-Operations-Users | DL-Operations-Share-Modify |

PowerShell verification identified five incorrectly configured group scopes. The existing groups were corrected through Global-to-Universal-to-Domain-Local conversion.

All ten security groups were subsequently verified.

![Security Group Scope Verification](../Screenshots/40B-Security-Group-Scope-Correction.png)

### 4. Automated Employee Group Assignment

PowerShell was used to retrieve employees from departmental organizational units and assign them to their corresponding Global security groups.

This approach included both manually and automatically provisioned employee accounts.

| Department | Verified Members |
|---|---:|
| IT | 10 |
| Human Resources | 10 |
| Finance | 10 |
| Sales | 10 |
| Operations | 10 |
| Total | 50 |

![Employee Membership Verification](../Screenshots/43-Employee-Group-Membership-Verification.png)

### 5. Security Group Nesting

Each departmental Global group was added to its corresponding Domain Local resource group.

Direct and recursive membership queries verified one direct group member and ten recursive employee members per resource group.

![Nested Group Membership](../Screenshots/45-Nested-Group-Membership-Verification.png)

### 6. Departmental Folder Creation

Five departmental folders were created using PowerShell under:

`C:\DuceTech\Shares`

![Departmental Folder Creation](../Screenshots/46-Departmental-Folder-Creation.png)

### 7. NTFS Permission Configuration

Existing inherited permissions were inspected before implementing explicit departmental access controls.

The IT folder was configured and verified first. The same security model was then automated across the remaining four departments.

| Security Principal | NTFS Permission |
|---|---|
| SYSTEM | Full Control |
| Administrators | Full Control |
| Corresponding Domain Local Group | Modify |

Broad inherited Users permissions were removed from the departmental folder ACLs.

All five folders were verified with three explicit Allow entries each.

![NTFS Verification Part 1](../Screenshots/50A-Departmental-NTFS-Permission-Verification.png)

![NTFS Verification Part 2](../Screenshots/50B-Departmental-NTFS-Permission-Verification.png)

### 8. SMB Network Share Configuration

Five departmental network shares were created with access-based enumeration enabled.

| Department | UNC Path |
|---|---|
| IT | `\\DT-DC01\IT` |
| Human Resources | `\\DT-DC01\HR` |
| Finance | `\\DT-DC01\Finance` |
| Sales | `\\DT-DC01\Sales` |
| Operations | `\\DT-DC01\Operations` |

Share permissions were configured as follows:

| Security Principal | Share Permission |
|---|---|
| Administrators | Full Control |
| Corresponding Domain Local Group | Change |

Both share and NTFS permissions must permit an operation for successful network resource access.

![SMB Share Verification](../Screenshots/52-Departmental-SMB-Share-Verification.png)

![SMB Permissions Part 1](../Screenshots/53A-Departmental-SMB-Permission-Verification.png)

![SMB Permissions Part 2](../Screenshots/53B-Departmental-SMB-Permission-Verification.png)

## End-to-End Resource Access Testing

### Authorized Access

Testing was performed from the domain-joined Windows 11 workstation using a standard IT department employee account.

The employee successfully accessed the IT network share, created a text document, and saved its contents.

![Authorized IT Share Access](../Screenshots/55-Authorized-IT-Share-Access.png)

### Unauthorized Access

The same employee attempted to access the remaining four departmental shares.

| Resource | Expected Result | Observed Result |
|---|---|---|
| IT | Allow | Passed |
| HR | Deny | Passed |
| Finance | Deny | Passed |
| Sales | Deny | Passed |
| Operations | Deny | Passed |

![Unauthorized HR Access](../Screenshots/56A-Unauthorized-HR-Access.png)

![Unauthorized Finance Access](../Screenshots/56B-Unauthorized-Finance-Access.png)

![Unauthorized Sales Access](../Screenshots/56C-Unauthorized-Sales-Access.png)

![Unauthorized Operations Access](../Screenshots/56D-Unauthorized-Operations-Access.png)

### Authorization Workflow

```mermaid
flowchart TD
    A[Standard IT Employee] --> B[Request Network Resource]
    B --> C{Share Permissions}
    C -->|Allowed| D{NTFS Permissions}
    C -->|Not Allowed| F[Access Denied]
    D -->|Allowed| E[Resource Access Granted]
    D -->|Not Allowed| F
```

### Security Token Discrepancy

The workstation's local security token did not display the expected departmental security groups, even after a fresh sign-in.

Server-side Active Directory queries confirmed the employee's direct Global group membership and indirect Domain Local group membership.

![Server-Side Membership Verification](../Screenshots/54C-Server-Side-Employee-Membership-Verification.png)

Network access tests produced the expected authorization results. The cause of the local security token discrepancy remains unconfirmed and is documented as an unresolved observation.

## Help Desk Case Study — DT-007

### Reported Issue

An IT department employee reports being unable to access the Finance network share.

### Investigation

- Identify the permission-denied error.
- Verify the employee's Active Directory account.
- Review departmental security group memberships.
- Compare memberships against resource permissions.
- Determine whether access has been authorized.

### Resolution

The restriction is consistent with the configured departmental access policy.

No permissions were modified. Additional access would require an approved request through the organization's designated authorization process.

### Recommended Ticket Disposition

Document the investigation, explain the existing access restriction to the employee, and route any legitimate access request to the appropriate resource owner or designated approver.

## Project Results

| Metric | Result |
|---|---:|
| Employee Accounts Retained | 50 |
| Employee Group Assignments | 50 |
| Security Groups Configured | 10 |
| Nested Group Relationships | 5 |
| Departmental Folders | 5 |
| Verified NTFS Permission Entries | 15 |
| SMB Network Shares | 5 |
| Verified Share Permission Entries | 10 |
| Successful Authorized Access Tests | 1 |
| Successfully Blocked Unauthorized Attempts | 4 |
| Expected Access Test Outcomes | 5/5 |

Access testing was performed using one representative IT employee account. The results do not establish that every employee or every possible permission combination has been individually tested.

## Technical Skills Demonstrated

- Active Directory security group administration
- Role-based access control
- AGDLP implementation
- Identity and access management
- PowerShell automation
- Security group scope conversion
- Direct and recursive group membership verification
- NTFS permission administration
- Access Control Lists and Access Control Entries
- SMB file sharing
- UNC network paths
- Least-privilege authorization
- Standard-user access testing
- Permission troubleshooting
- Enterprise access approval procedures
- Technical documentation

## Supporting Documentation

- [Troubleshooting and Incident Documentation](Troubleshooting.md)
- [PowerShell Command Reference](PowerShell-Commands.md)
- [Automation Scripts](Scripts/)

## Phase Status

Technical implementation completed.

Departmental security groups, nested memberships, NTFS permissions, and SMB shares have been configured and verified. Representative authorized and unauthorized network access tests produced the expected results.

The local security token discrepancy remains documented for future investigation.

---

[Return to Main Repository](../../README.md)
