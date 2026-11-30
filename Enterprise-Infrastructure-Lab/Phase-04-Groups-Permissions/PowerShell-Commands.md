
# Phase 04 — PowerShell Command Reference

## Overview

This reference documents the PowerShell and Windows command-line procedures used to implement, administer, verify, and troubleshoot departmental resource authorization within the DuceTech enterprise environment.

## Execution Environment

Unless otherwise specified, administrative PowerShell commands were executed using:

- Virtual machine: DT-DC01
- Windows hostname: DT-DC01
- Operating system: Windows Server 2025
- Account: DUCETECH\Administrator
- Privileges: Elevated Windows PowerShell
- Domain: ducetech.test

Employee access tests were performed from Windows11-Lab (DT-WS01) using a standard domain user account.

---

## 1. Infrastructure Health Verification

### Verify Server Identity

```powershell
hostname
```

### Verify Critical Services

```powershell
Get-Service NTDS, DNS
```

### Verify Domain Configuration

```powershell
Get-ADDomain | Select-Object DNSRoot, NetBIOSName
```

### Verify Employee Account Retention

```powershell
(Get-ADUser -Filter * -SearchBase "OU=Employees,OU=DuceTech,DC=ducetech,DC=test").Count
```

### Verify DNS and Domain Controller Connectivity

```powershell
dcdiag /test:DNS /DnsBasic
```

### Verified Results

- Active Directory Domain Services running.
- DNS Server running.
- Domain controller connectivity test passed.
- DNS diagnostic test passed.
- All 50 employee accounts retained following the physical host restart.

---

## 2. Security Group Verification

```powershell
Get-ADGroup -Filter * -SearchBase "OU=Groups,OU=DuceTech,DC=ducetech,DC=test" |
Sort-Object GroupScope, Name |
Format-Table Name, GroupScope, GroupCategory -AutoSize
```

### Purpose

Retrieve security groups and verify their configured scope and category.

Initial verification identified five resource groups incorrectly configured with Global scope.

![Security Group Scope Misconfiguration](../Screenshots/40A-Security-Group-Scope-Misconfiguration.png)

---

## 3. Security Group Scope Correction

```powershell
$Groups = Get-ADGroup -Filter * -SearchBase "OU=Domain Local,OU=Groups,OU=DuceTech,DC=ducetech,DC=test"

foreach ($Group in $Groups) {
    Set-ADGroup -Identity $Group -GroupScope Universal -ErrorAction Stop
    Set-ADGroup -Identity $Group -GroupScope DomainLocal -ErrorAction Stop
    Write-Host "Corrected: $($Group.Name)" -ForegroundColor Green
}
```

### Purpose

Correct the five incorrectly configured resource groups without deleting and recreating them.

### Conversion Sequence

Global → Universal → Domain Local

Group scope conversions are subject to existing membership and nesting restrictions.

### Verified Results

- Five Global security groups.
- Five Domain Local security groups.
- All ten groups configured with the Security category.

![Security Group Scope Correction](../Screenshots/40B-Security-Group-Scope-Correction.png)

---

## 4. Employee Group Assignment Prevalidation

```powershell
$BaseOU = "OU=Employees,OU=DuceTech,DC=ducetech,DC=test"

$DepartmentMap = [ordered]@{
    "IT"              = "GG-IT-Users"
    "Human Resources" = "GG-HR-Users"
    "Finance"         = "GG-Finance-Users"
    "Sales"           = "GG-Sales-Users"
    "Operations"      = "GG-Operations-Users"
}

foreach ($Department in $DepartmentMap.Keys) {
    $Users = @(Get-ADUser -Filter * -SearchBase "OU=$Department,$BaseOU" -ErrorAction Stop)
    $Group = Get-ADGroup -Identity $DepartmentMap[$Department] -ErrorAction Stop

    [PSCustomObject]@{
        Department = $Department
        TargetGroup = $Group.Name
        Employees = $Users.Count
        GroupScope = $Group.GroupScope
    }
}
```

### Purpose

Validate employee counts, departmental mappings, target group existence, and group scope before modifying Active Directory memberships.

This procedure is read-only.

### Verified Results

Five departments containing ten employees each, with five correctly configured Global target groups.

![Employee Group Assignment Prevalidation](../Screenshots/41-Employee-Group-Assignment-Prevalidation.png)

---

## 5. Automated Employee Group Assignment

Requires the BaseOU and DepartmentMap variables defined in Section 4.

```powershell
foreach ($Department in $DepartmentMap.Keys) {
    $Users = @(Get-ADUser -Filter * -SearchBase "OU=$Department,$BaseOU" -ErrorAction Stop)
    $GroupName = $DepartmentMap[$Department]

    Add-ADGroupMember -Identity $GroupName -Members $Users -ErrorAction Stop

    Write-Host "Assigned $($Users.Count) employees to $GroupName" -ForegroundColor Green
}
```

### Purpose

Automate departmental security group membership assignments using employee OU placement.

OU-based selection included both manually and automatically provisioned employees.

![Automated Employee Group Assignment](../Screenshots/42-Automated-Employee-Group-Assignment.png)

### Independent Membership Verification

```powershell
foreach ($Department in $DepartmentMap.Keys) {
    $GroupName = $DepartmentMap[$Department]

    [PSCustomObject]@{
        Department = $Department
        Group = $GroupName
        Members = @(Get-ADGroupMember -Identity $GroupName -ErrorAction Stop).Count
    }
}
```

### Verified Results

| Department | Members |
|---|---:|
| IT | 10 |
| Human Resources | 10 |
| Finance | 10 |
| Sales | 10 |
| Operations | 10 |
| Total | 50 |

![Employee Membership Verification](../Screenshots/43-Employee-Group-Membership-Verification.png)

---

## 6. Automated Security Group Nesting

```powershell
$GroupMap = [ordered]@{
    "GG-IT-Users"         = "DL-IT-Share-Modify"
    "GG-HR-Users"         = "DL-HR-Share-Modify"
    "GG-Finance-Users"    = "DL-Finance-Share-Modify"
    "GG-Sales-Users"      = "DL-Sales-Share-Modify"
    "GG-Operations-Users" = "DL-Operations-Share-Modify"
}

foreach ($GlobalGroup in $GroupMap.Keys) {
    $ResourceGroup = $GroupMap[$GlobalGroup]

    Add-ADGroupMember -Identity $ResourceGroup -Members $GlobalGroup -ErrorAction Stop

    Write-Host "Nested: $GlobalGroup -> $ResourceGroup" -ForegroundColor Green
}
```

### Purpose

Implement AGDLP by nesting departmental Global groups inside corresponding Domain Local resource groups.

![Automated Group Nesting](../Screenshots/44-Automated-Security-Group-Nesting.png)

### Direct and Recursive Membership Verification

```powershell
foreach ($ResourceGroup in $GroupMap.Values) {
    [PSCustomObject]@{
        ResourceGroup = $ResourceGroup
        DirectMembers = @(Get-ADGroupMember -Identity $ResourceGroup).Count
        RecursiveMembers = @(Get-ADGroupMember -Identity $ResourceGroup -Recursive).Count
    }
}
```

### Verified Results

Each resource group contained:

- One direct Global group member.
- Ten recursive employee members.

![Nested Membership Verification](../Screenshots/45-Nested-Group-Membership-Verification.png)

---

## 7. Departmental Folder Creation

```powershell
$ShareRoot = "C:\DuceTech\Shares"

$Departments = @("IT", "HR", "Finance", "Sales", "Operations")

New-Item -Path $ShareRoot -ItemType Directory -Force | Out-Null

foreach ($Department in $Departments) {
    New-Item -Path "$ShareRoot\$Department" -ItemType Directory -Force | Out-Null
    Write-Host "Folder prepared: $ShareRoot\$Department" -ForegroundColor Green
}
```

### Folder Verification

```powershell
Get-ChildItem -Path "C:\DuceTech\Shares" -Directory |
Select-Object Name, FullName
```

### Verified Results

Five departmental filesystem folders were created.

![Departmental Folder Creation](../Screenshots/46-Departmental-Folder-Creation.png)

---

## 8. NTFS Permission Baseline

```powershell
Get-Acl "C:\DuceTech\Shares\IT" |
Select-Object -ExpandProperty Access |
Format-Table IdentityReference, FileSystemRights, AccessControlType, IsInherited -AutoSize
```

### Purpose

Inspect existing access control entries before modifying filesystem permissions.

The baseline revealed inherited permissions that could grant broader access than intended.

![NTFS Permission Baseline](../Screenshots/47-NTFS-Permission-Baseline.png)

---

## 9. IT Folder NTFS Configuration

```powershell
$Path = "C:\DuceTech\Shares\IT"

$Acl = Get-Acl -Path $Path

$Acl.SetAccessRuleProtection($true, $false)

foreach ($Rule in @($Acl.Access)) {
    $Acl.RemoveAccessRuleSpecific($Rule)
}

$Permissions = @{
    "NT AUTHORITY\SYSTEM"         = "FullControl"
    "BUILTIN\Administrators"      = "FullControl"
    "DUCETECH\DL-IT-Share-Modify"  = "Modify"
}

foreach ($Principal in $Permissions.Keys) {
    $Rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        $Principal,
        $Permissions[$Principal],
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )

    $Acl.AddAccessRule($Rule)
}

Set-Acl -Path $Path -AclObject $Acl -ErrorAction Stop
```

### Purpose

Replace inherited and existing access entries with explicit departmental authorization rules.

SYSTEM and Administrators retain Full Control. The corresponding resource group receives Modify permission.

### Verification

```powershell
Get-Acl "C:\DuceTech\Shares\IT" |
Select-Object -ExpandProperty Access |
Format-Table IdentityReference, FileSystemRights, AccessControlType, IsInherited -AutoSize
```

![IT Folder NTFS Verification](../Screenshots/48-IT-Folder-NTFS-Permission-Verification.png)

---

## 10. Automated Departmental NTFS Configuration

```powershell
$Departments = @("HR", "Finance", "Sales", "Operations")

foreach ($Department in $Departments) {

    $Path = "C:\DuceTech\Shares\$Department"
    $Acl = Get-Acl -Path $Path -ErrorAction Stop

    $Acl.SetAccessRuleProtection($true, $false)

    foreach ($Rule in @($Acl.Access)) {
        $Acl.RemoveAccessRuleSpecific($Rule)
    }

    $Permissions = @{
        "NT AUTHORITY\SYSTEM" = "FullControl"
        "BUILTIN\Administrators" = "FullControl"
        "DUCETECH\DL-$Department-Share-Modify" = "Modify"
    }

    foreach ($Principal in $Permissions.Keys) {
        $Rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
            $Principal,
            $Permissions[$Principal],
            "ContainerInherit,ObjectInherit",
            "None",
            "Allow"
        )

        $Acl.AddAccessRule($Rule)
    }

    Set-Acl -Path $Path -AclObject $Acl -ErrorAction Stop

    Write-Host "NTFS permissions configured: $Department" -ForegroundColor Green
}
```

### Purpose

Apply the verified IT folder security model to the remaining four departmental folders.

![Automated NTFS Configuration](../Screenshots/49-Automated-Departmental-NTFS-Configuration.png)

### Independent ACL Verification

```powershell
foreach ($Department in @("IT","HR","Finance","Sales","Operations")) {

    $Acl = Get-Acl "C:\DuceTech\Shares\$Department"

    Write-Host "`nDepartment: $Department" -ForegroundColor Cyan

    $Acl.Access |
    Format-Table IdentityReference, FileSystemRights, AccessControlType, IsInherited -AutoSize
}
```

### Verified Results

- Five departmental folders secured.
- Three explicit Allow entries per folder.
- Fifteen verified NTFS permission entries.

![NTFS Verification Part 1](../Screenshots/50A-Departmental-NTFS-Permission-Verification.png)

![NTFS Verification Part 2](../Screenshots/50B-Departmental-NTFS-Permission-Verification.png)

### Safety Considerations

These commands replace existing ACL entries and disable inheritance.

They were designed specifically for newly created departmental lab folders. They should not be applied to production resources or Windows system directories without authorization, permission backups, dependency analysis, and a recovery plan.

---

## 11. Automated SMB Share Creation

```powershell
foreach ($Department in @("IT","HR","Finance","Sales","Operations")) {

    New-SmbShare `
        -Name $Department `
        -Path "C:\DuceTech\Shares\$Department" `
        -FullAccess "BUILTIN\Administrators" `
        -ChangeAccess "DUCETECH\DL-$Department-Share-Modify" `
        -FolderEnumerationMode AccessBased `
        -ErrorAction Stop | Out-Null

    Write-Host "SMB share created: \\DT-DC01\$Department" -ForegroundColor Green
}
```

### Purpose

Publish departmental folders as SMB network shares with restricted share-level permissions.

![Automated SMB Share Creation](../Screenshots/51-Automated-Departmental-SMB-Share-Creation.png)

### Share Verification

```powershell
Get-SmbShare -Name IT,HR,Finance,Sales,Operations |
Format-Table Name, Path, FolderEnumerationMode -AutoSize
```

![SMB Share Verification](../Screenshots/52-Departmental-SMB-Share-Verification.png)

### Share Permission Verification

```powershell
foreach ($Department in @("IT","HR","Finance","Sales","Operations")) {

    Get-SmbShareAccess -Name $Department |
    Format-Table Name, AccountName, AccessControlType, AccessRight -AutoSize
}
```

### Verified Results

- Five SMB network shares.
- Administrators granted Full share access.
- Corresponding departmental groups granted Change access.
- Ten verified share permission entries.

![SMB Permissions Part 1](../Screenshots/53A-Departmental-SMB-Permission-Verification.png)

![SMB Permissions Part 2](../Screenshots/53B-Departmental-SMB-Permission-Verification.png)

---

## 12. Workstation Identity and Security Token Diagnostics

### Execution Environment

- Virtual machine: Windows11-Lab
- Windows hostname: DT-WS01
- Account: DUCETECH\j.carter
- Application: Command Prompt
- Privileges: Standard user

```cmd
whoami
whoami /groups | findstr /i "GG-IT DL-IT"
```

### Full Security Token Inspection

```cmd
whoami /groups
```

### Observed Results

The domain user identity was confirmed. Expected departmental group names were absent from the displayed local security token.

![Security Token Discrepancy](../Screenshots/54A-Employee-Security-Token-Discrepancy.png)

![Security Token Reverification](../Screenshots/54B-Employee-Security-Token-Reverification.png)

The discrepancy remained unresolved during Phase 04.

---

## 13. Server-Side Employee Membership Investigation

Executed from elevated PowerShell on DT-DC01.

```powershell
Get-ADPrincipalGroupMembership -Identity "j.carter" |
Format-Table Name, GroupScope, GroupCategory -AutoSize

Get-ADGroupMember -Identity "DL-IT-Share-Modify" -Recursive |
Where-Object SamAccountName -eq "j.carter" |
Select-Object Name, SamAccountName
```

### Verified Results

- Expected Global security group membership confirmed.
- Recursive Domain Local resource group membership confirmed.
- No additional membership changes required for the tested network access scenario.

![Server-Side Membership Verification](../Screenshots/54C-Server-Side-Employee-Membership-Verification.png)

---

## 14. Effective Resource Access Testing

Testing was performed through Windows Run and File Explorer using the standard employee account.

| UNC Path | Expected | Observed |
|---|---|---|
| `\\DT-DC01\IT` | Allow | Allowed |
| `\\DT-DC01\HR` | Deny | Denied |
| `\\DT-DC01\Finance` | Deny | Denied |
| `\\DT-DC01\Sales` | Deny | Denied |
| `\\DT-DC01\Operations` | Deny | Denied |

File creation and modification were demonstrated within the authorized IT share.

![Authorized IT Access](../Screenshots/55-Authorized-IT-Share-Access.png)

![Unauthorized Finance Access](../Screenshots/56B-Unauthorized-Finance-Access.png)

These tests demonstrate the expected network authorization behavior for the representative employee account.

---

## 15. PowerShell Command Reference

| Command | Function |
|---|---|
| Get-Service | Retrieve Windows service status |
| Get-ADDomain | Retrieve Active Directory domain information |
| Get-ADUser | Retrieve Active Directory user accounts |
| Get-ADGroup | Retrieve Active Directory groups |
| Set-ADGroup | Modify existing group properties |
| Add-ADGroupMember | Add users or groups to security groups |
| Get-ADGroupMember | Retrieve group membership |
| Get-ADPrincipalGroupMembership | Retrieve principal group memberships |
| New-Item | Create filesystem objects |
| Get-ChildItem | Enumerate filesystem objects |
| Get-Acl | Retrieve access control information |
| Set-Acl | Apply access control information |
| New-SmbShare | Create SMB network shares |
| Get-SmbShare | Retrieve SMB share configuration |
| Get-SmbShareAccess | Retrieve share-level permissions |
| Where-Object | Filter objects |
| Select-Object | Select object properties |
| Sort-Object | Sort returned objects |
| Format-Table | Display structured output |
| Write-Host | Display informational messages |

---

## 16. PowerShell Programming Concepts

| Concept | Application |
|---|---|
| Variables | Store paths, group names, and objects |
| Arrays | Store departmental names |
| Ordered Hashtables | Map departments to security groups |
| foreach | Process multiple departments or groups |
| PSCustomObject | Generate structured verification output |
| Pipeline | Pass objects between commands |
| ErrorAction Stop | Treat command errors as terminating errors |
| Out-Null | Suppress unnecessary output |
| .Count | Count returned objects |
| Recursive Queries | Inspect nested group membership |

---

## 17. Automation Workflow

```mermaid
flowchart TD
    A[Verify Infrastructure Health] --> B[Validate Security Groups]
    B --> C[Correct Group Scope]
    C --> D[Validate Employee Mappings]
    D --> E[Assign Employee Memberships]
    E --> F[Configure Group Nesting]
    F --> G[Create Departmental Folders]
    G --> H[Configure NTFS Permissions]
    H --> I[Create SMB Shares]
    I --> J[Verify Resource Permissions]
    J --> K[Test Standard User Access]
    K --> L[Document Results and Discrepancies]
```

## Implementation Limitations

- The automation was developed for an isolated single-domain lab.
- The domain controller also serves as the lab file server.
- The original command blocks do not provide transactional rollback.
- Membership counts do not independently prove every individual assignment.
- SMB share creation commands assume the intended shares do not already exist.
- ACL replacement commands require careful review before reuse.
- Representative access testing used one employee account.
- The local security token discrepancy remains unresolved.

---

[Return to Phase 04 Overview](README.md)
