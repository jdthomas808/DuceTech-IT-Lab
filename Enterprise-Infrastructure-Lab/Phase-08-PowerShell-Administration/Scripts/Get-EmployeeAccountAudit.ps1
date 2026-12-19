Import-Module ActiveDirectory -ErrorAction Stop

$ReportPath = "C:\DuceTech\Reports"

New-Item -Path $ReportPath -ItemType Directory -Force | Out-Null

$Employees = Get-ADUser -Filter * `
    -SearchBase "OU=Employees,OU=DuceTech,DC=ducetech,DC=test" `
    -Properties LockedOut, PasswordExpired `
    -ErrorAction Stop

$Report = $Employees | Select-Object Name,
    SamAccountName,
    @{Name="Department";Expression={($_.DistinguishedName -split ',')[1] -replace '^OU=',''}},
    Enabled,
    LockedOut,
    PasswordExpired

$ReportFile = Join-Path $ReportPath "Employee-Account-Audit.csv"

$Report | Export-Csv $ReportFile -NoTypeInformation -ErrorAction Stop

Write-Host "===== DUCETECH EMPLOYEE ACCOUNT AUDIT ====="
Write-Host "Accounts audited: $($Report.Count)"
Write-Host "Disabled accounts: $(($Report | Where-Object {$_.Enabled -eq $false}).Count)"
Write-Host "Locked accounts: $(($Report | Where-Object {$_.LockedOut -eq $true}).Count)"
Write-Host "Expired or change-required passwords: $(($Report | Where-Object {$_.PasswordExpired -eq $true}).Count)"
Write-Host "Report saved to: $ReportFile"
