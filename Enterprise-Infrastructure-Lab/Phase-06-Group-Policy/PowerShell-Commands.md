# Phase 06 — PowerShell and Administrative Commands

[Return to Phase 06](README.md)

These commands document the lab workflow. Confirm the target machine, account and authorization before running administrative changes.

## 1. Domain controller health

**DT-DC01 VM — elevated Windows PowerShell**

```powershell
hostname
Get-Service NTDS,DNS,DHCPServer
Get-ADDomain
Get-ADUser -Filter * -SearchBase "OU=Employees,OU=DuceTech,DC=ducetech,DC=test" | Measure-Object
dcdiag /test:DNS /DnsBasic
```

Expected lab baseline: running services, ducetech.test domain, 50 employee accounts and passing basic DNS diagnostics.

## 2. Workstation connectivity

**Windows11-Lab VM (DT-WS01) — Command Prompt**

```cmd
hostname
whoami
ipconfig /all
ping 192.168.50.10
nltest /dsgetdc:ducetech.test
nslookup DT-DC01.ducetech.test
dir \\ducetech.test\SYSVOL
```

192.168.50.10 is the domain controller providing AD, DNS and DHCP. The workstation reservation is 192.168.50.100.

For DHCP recovery, after confirming the server is available, use elevated Command Prompt on DT-WS01:

```cmd
ipconfig /renew "Ethernet0"
```

## 3. Group Policy

**DT-DC01 — authorized domain administrator:** open `gpmc.msc` to inspect GPO configuration and links.

**DT-WS01 — affected standard domain user, Command Prompt**

```cmd
whoami
gpupdate /target:user /force
gpresult /r /scope user
control
```

Finance user should receive the restriction; IT user should retain access. Check applied and filtered GPOs rather than relying only on refresh success.

**DT-WS01 — elevated Command Prompt**

```cmd
hostname
gpupdate /target:computer /force
gpresult /r /scope computer
reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\RemovableStorageDevices" /v Deny_All
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v InactivityTimeoutSecs
```

Observed values: Deny_All = 0x1; InactivityTimeoutSecs = 0x12c (300 seconds). Registry values confirm configuration, not necessarily functional enforcement.

## 4. Remote account administration

**DT-WS01 — elevated Windows PowerShell with RSAT and authorized domain credentials**

```powershell
Get-Module -ListAvailable ActiveDirectory
Get-ADUser -Identity "t.doodle" -Properties LockedOut
Set-ADAccountPassword -Identity "t.doodle" -Reset -NewPassword (Read-Host "Enter temporary password" -AsSecureString) -ErrorAction Stop
Set-ADUser -Identity "t.doodle" -ChangePasswordAtLogon $true
Get-ADUser -Identity "t.doodle" -Properties LockedOut,pwdLastSet | Select-Object Name,Enabled,LockedOut,pwdLastSet
```

Proceed to the change-password requirement only after the reset succeeds. Verify authentication separately. Never publish credentials.

## 5. VM migration diagnostics

**Physical Windows host — PowerShell**

```powershell
Get-PSDrive C,D
Select-String -Path "C:\DuceTech-Lab\Windows11-Lab\Windows11-Lab.vmx" -Pattern '\.vmdk|workingDir|snapshotDirectory'
```

Robocopy was used after graceful VM shutdown, followed by VMware virtual disk chain consistency verification. Migration is a completed recovery action, not a routine command to repeat. Preserve the offline recovery copy and verify the active VM path before any storage changes.

[Incident details](Troubleshooting.md)
