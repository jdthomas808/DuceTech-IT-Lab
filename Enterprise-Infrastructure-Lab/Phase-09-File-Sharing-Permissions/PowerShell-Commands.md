# Phase 09 — PowerShell Command Reference

[Return to Phase 09](README.md)

The following commands document the logic used during lab troubleshooting. Run server-side commands in an authorized administrative session on DT-DC01. Run user-access tests as the affected standard user on DT-WS01, not as a domain administrator. Configuration changes below are examples from the controlled lab exercises; do not apply them indiscriminately in production.

## 1. Identify machine and validate network/trust

~~~powershell
hostname
whoami
ipconfig /all
Test-Connection 192.168.50.10 -Count 4
Resolve-DnsName DT-DC01.ducetech.test -Type A
Test-NetConnection DT-DC01 -Port 445
nltest /dsgetdc:ducetech.test /force
Test-ComputerSecureChannel -Verbose
~~~

On the DHCP-enabled workstation lab interface only, after confirming the correct machine and adapter:

~~~powershell
if ($env:COMPUTERNAME -ne 'DT-WS01') { throw 'Wrong machine' }
ipconfig /release Ethernet0
ipconfig /renew Ethernet0
ipconfig /flushdns
~~~

When connectivity and domain discovery are confirmed but member workstation trust is broken, use an authorized domain credential entered securely (never embed a password):

~~~powershell
if ($env:COMPUTERNAME -ne 'DT-WS01') { throw 'Wrong machine' }
$cred = Get-Credential -UserName 'DUCETECH\Administrator' -Message 'Authorized domain credential'
Test-ComputerSecureChannel -Repair -Server 'DT-DC01.ducetech.test' -Credential $cred -Verbose
Test-ComputerSecureChannel -Verbose
Test-Path '\\DT-DC01\SYSVOL'
~~~

## 2. Identity and entitlement checks (DC)

~~~powershell
Get-ADUser -Identity 'j.carter' -Properties LockedOut, PasswordExpired |
    Select-Object Name, Enabled, LockedOut, PasswordExpired, DistinguishedName

Get-ADPrincipalGroupMembership -Identity 'j.carter' |
    Select-Object Name, GroupScope, GroupCategory

Get-ADGroupMember -Identity 'DL-Finance-Share-Modify' |
    Select-Object Name, ObjectClass
~~~

OU placement is not a substitute for security group membership. Verify both.

## 3. Compare SMB and NTFS permissions (DC)

~~~powershell
Get-SmbShareAccess -Name 'IT'

(Get-Acl 'C:\DuceTech\Shares\IT').Access |
    Select-Object IdentityReference, FileSystemRights, AccessControlType
~~~

For the controlled read-only exercise, the Change right was temporarily replaced by Read and subsequently restored. The restoration example below assumes the named group is configured as Read and has been approved for Change; inspect current access before running it.

~~~powershell
if ($env:COMPUTERNAME -ne 'DT-DC01') { throw 'Wrong machine' }
Revoke-SmbShareAccess -Name IT -AccountName 'DUCETECH\DL-IT-Share-Modify' -Force
Grant-SmbShareAccess -Name IT -AccountName 'DUCETECH\DL-IT-Share-Modify' -AccessRight Change -Force
Get-SmbShareAccess -Name IT
~~~

The NTFS ACL was not modified in this incident.

## 4. Department transfer (DC)

After verifying an approved change and the existing OU and groups:

~~~powershell
if ($env:COMPUTERNAME -ne 'DT-DC01') { throw 'Wrong machine' }
Get-ADUser -Identity 'j.carter' |
    Move-ADObject -TargetPath 'OU=Finance,OU=Employees,OU=DuceTech,DC=ducetech,DC=test'
Remove-ADGroupMember -Identity 'GG-IT-Users' -Members 'j.carter' -Confirm:$false
Add-ADGroupMember -Identity 'GG-Finance-Users' -Members 'j.carter'
Get-ADPrincipalGroupMembership -Identity 'j.carter' | Select-Object Name
~~~

Perform a fresh logon on DT-WS01 as j.carter to update the interactive security token, then verify both resource outcomes:

~~~powershell
whoami
whoami /groups | Select-String 'DUCETECH'
Test-Path '\\DT-DC01\IT'
Test-Path '\\DT-DC01\Finance'
Set-Content '\\DT-DC01\Finance\James-Transfer-Test.txt' -Value 'Finance access verified.'
Get-Content '\\DT-DC01\Finance\James-Transfer-Test.txt'
~~~

Expected: IT denied; Finance allowed. Only write the designated lab test file.

## 5. Diagnose drive mapping (workstation, affected user)

~~~powershell
net use
Test-Path '\\DT-DC01\Finance'
gpupdate /force
gpresult /r /scope user
net use
Get-Content 'F:\James-Transfer-Test.txt'
~~~

The manual mapping was used as a baseline; check for a drive-letter conflict first:

~~~powershell
if (Get-PSDrive -Name F -ErrorAction SilentlyContinue) { throw 'F: already in use' }
net use F: '\\DT-DC01\Finance' /persistent:yes
net use
~~~

Before testing automatic deployment, removed only the manual test mapping, confirmed its absence and refreshed policy:

~~~powershell
net use F: /delete
net use
gpupdate /force
gpresult /r /scope user
net use
~~~

If the GPO is excluded with Disabled (Link), verify the approved Finance OU link in Group Policy Management and restore it if authorized. A valid UNC path with a missing drive points toward mapping/policy rather than share access.

## 6. Investigate and remove unintended HR access (DC)

~~~powershell
Get-ADPrincipalGroupMembership -Identity 'j.carter' | Select-Object Name
Get-ADGroupMember -Identity 'DL-HR-Share-Modify' | Select-Object Name, ObjectClass
Get-SmbShareAccess -Name 'HR'
(Get-Acl 'C:\DuceTech\Shares\HR').Access |
    Select-Object IdentityReference, FileSystemRights, AccessControlType
~~~

After confirming the HR membership was not authorized in this scenario:

~~~powershell
if ($env:COMPUTERNAME -ne 'DT-DC01') { throw 'Wrong machine' }
Remove-ADGroupMember -Identity 'GG-HR-Users' -Members 'j.carter' -Confirm:$false
Get-ADPrincipalGroupMembership -Identity 'j.carter' | Select-Object Name
~~~

Sign out and sign back in as j.carter on DT-WS01. Verify intended access remains and unintended access is denied:

~~~powershell
if ($env:COMPUTERNAME -ne 'DT-WS01' -or $env:USERNAME -ne 'j.carter') {
    throw 'Wrong machine or user account'
}
whoami /groups | Select-String 'DUCETECH'
Test-Path '\\DT-DC01\Finance'
Test-Path '\\DT-DC01\HR'
Get-Content '\\DT-DC01\Finance\James-Transfer-Test.txt'
~~~

Expected: Finance True; HR Access Denied/False. Do not change the HR resource ACL when the incorrect entitlement is the root cause.

## 7. Final infrastructure validation (DC)

~~~powershell
Get-Service NTDS, DNS, DHCPServer, LanmanServer
(Get-ADUser -Filter * -SearchBase 'OU=Employees,OU=DuceTech,DC=ducetech,DC=test' | Measure-Object).Count
Get-ADGroup -Filter 'Name -like "GG-*-Users"' | ForEach-Object {
    [PSCustomObject]@{ Group = $_.Name; Members = (Get-ADGroupMember $_ | Measure-Object).Count }
} | Format-Table -AutoSize
Get-SmbShare -Name IT, HR, Finance, Sales, Operations | Format-Table Name, Path -AutoSize
~~~

Final workstation checks: secure channel, network connectivity, DNS resolution, TCP 445, SYSVOL, and affected-user file access. Record observed results rather than assuming successful command execution means the incident is resolved.
