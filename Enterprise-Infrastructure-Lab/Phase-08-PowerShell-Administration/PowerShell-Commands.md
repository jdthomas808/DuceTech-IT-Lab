
# Phase 08 — PowerShell Command Reference

## 1. Infrastructure Health

**Environment:** DT-DC01 | Elevated Windows PowerShell

```powershell
Get-Service NTDS, DNS, DHCPServer
Get-ADDomain
dcdiag /test:DNS /DnsBasic
```

**Purpose:** Verify essential infrastructure services and domain health.

**Environment:** Windows11-Lab (DT-WS01) | Elevated Windows PowerShell

```powershell
Test-Connection 192.168.50.10 -Count 4
Resolve-DnsName DT-DC01.ducetech.test
Test-ComputerSecureChannel -Verbose
```

192.168.50.10 is the domain controller and internal DNS server.

## 2. Active Directory Account Administration

**Environment:** DT-DC01 | Elevated Windows PowerShell

```powershell
Get-ADUser -Identity "j.carter" -Properties LockedOut, PasswordExpired

Get-ADUser -Filter * `
    -SearchBase "OU=Employees,OU=DuceTech,DC=ducetech,DC=test" `
    -Properties LockedOut |
    Where-Object {
        $_.Enabled -eq $false -or $_.LockedOut -eq $true
    } |
    Select-Object Name, SamAccountName, Enabled, LockedOut
```

**Purpose:** Investigate authentication issues and identify disabled or locked employee accounts.

## 3. Security Group and Permission Auditing

**Environment:** DT-DC01 | Elevated Windows PowerShell

```powershell
Get-ADPrincipalGroupMembership -Identity "j.carter"

Get-ADGroupMember -Identity "DL-IT-Share-Modify"

Get-SmbShareAccess -Name "IT"

(Get-Acl "C:\DuceTech\Shares\IT").Access
```

**Purpose:** Trace authorization from employee group membership through SMB and NTFS permissions.

**Environment:** Windows11-Lab (DT-WS01) | Standard employee account

```powershell
whoami
Test-Path "\\DT-DC01\IT"
Test-Path "\\DT-DC01\Finance"
```

**Expected result:** IT access permitted and Finance access denied for James Carter.

## 4. Windows Service Management

**Environment:** Windows11-Lab (DT-WS01) | Elevated Windows PowerShell

```powershell
Get-Service Spooler
Start-Service Spooler
Get-Service Spooler
```

**Purpose:** Identify and restore a stopped Print Spooler service.

## 5. Workstation Performance Diagnostics

**Environment:** Windows11-Lab (DT-WS01) | Elevated Windows PowerShell

```powershell
Get-CimInstance Win32_OperatingSystem |
    Select-Object TotalVisibleMemorySize, FreePhysicalMemory

Get-CimInstance Win32_Processor |
    Select-Object Name, LoadPercentage

Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 5 Name, Id,
        @{Name="MemoryMB";Expression={
            [math]::Round($_.WorkingSet64 / 1MB, 2)
        }}
```

**Purpose:** Identify potential CPU and memory bottlenecks before applying corrective actions.

## 6. Event Log Analysis

**Environment:** Windows11-Lab (DT-WS01) | Elevated Windows PowerShell

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'System'
    Level = 1,2
    StartTime = (Get-Date).AddHours(-24)
} -MaxEvents 10 |
    Select-Object TimeCreated, Id, ProviderName,
        LevelDisplayName, Message |
    Format-List
```

**Purpose:** Identify recent critical events and errors for incident investigation.

## 7. System Integrity Diagnostics

**Environment:** Windows11-Lab (DT-WS01) | Elevated Windows PowerShell

```powershell
Get-Service CryptSvc

Get-CimInstance Win32_Service -Filter "Name='CryptSvc'" |
    Select-Object Name, State, StartMode, ExitCode, ProcessId

chkdsk C: /scan
sfc /verifyonly
DISM /Online /Cleanup-Image /ScanHealth
```

**Purpose:** Investigate recurring service failures and potential Windows system file corruption.

These diagnostic checks identified integrity violations and DISM error 4448. Corrective system file repairs were deferred.

## 8. VMware Virtual Disk Recovery

**Environment:** Physical host PC | Elevated PowerShell

```powershell
Select-String `
    -Path "C:\DuceTech-Lab\DT-DC01\DT-DC01.vmx" `
    -Pattern '\.vmdk'

& "C:\Program Files\VMware\VMware Workstation\vmware-vdiskmanager.exe" `
    -e "C:\DuceTech-Lab\DT-DC01\DT-DC01-000004.vmdk"
```

**Purpose:** Identify the active virtual disk and check disk chain consistency.

The VMware repair option (-R) successfully repaired the affected disk during the incident. A subsequent consistency check passed.

Repair operations require appropriate backup precautions and verification of the correct virtual disk.

## 9. Administrative Reporting Automation

**Environment:** DT-DC01 | Elevated Windows PowerShell

```powershell
& "C:\DuceTech\Scripts\Get-EmployeeAccountAudit.ps1"

Import-Csv "C:\DuceTech\Reports\Employee-Account-Audit.csv" |
    Group-Object Department
```

**Purpose:** Execute the reusable account audit script and validate departmental record counts.

[View the complete automation script](Scripts/Get-EmployeeAccountAudit.ps1)

## Administrative Principles

- Understand the purpose of a command before executing it.
- Use diagnostic evidence to guide corrective actions.
- Apply least privilege and obtain appropriate authorization.
- Validate results rather than relying solely on successful command execution.
- Document findings and escalate unresolved incidents.
