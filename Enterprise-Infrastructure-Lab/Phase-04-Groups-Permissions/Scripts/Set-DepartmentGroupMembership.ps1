
# DuceTech Enterprise Infrastructure Lab
# Phase 04 - Departmental Group Membership and AGDLP
# Requires existing departmental OUs and security groups.
# Run only in the authorized DuceTech lab.

#Requires -RunAsAdministrator
#Requires -Modules ActiveDirectory

$ErrorActionPreference = "Stop"

Import-Module ActiveDirectory

$BaseOU = "OU=Employees,OU=DuceTech,DC=ducetech,DC=test"

$DepartmentMap = [ordered]@{
    "IT"              = "IT"
    "Human Resources" = "HR"
    "Finance"         = "Finance"
    "Sales"           = "Sales"
    "Operations"      = "Operations"
}

# Validate all departments and groups before deployment.

foreach ($Department in $DepartmentMap.Keys) {

    $Code = $DepartmentMap[$Department]
    $GlobalGroup = Get-ADGroup "GG-$Code-Users"
    $ResourceGroup = Get-ADGroup "DL-$Code-Share-Modify"

    $Users = @(Get-ADUser -Filter * `
        -SearchBase "OU=$Department,$BaseOU")

    if ($GlobalGroup.GroupScope -ne "Global" -or
        $GlobalGroup.GroupCategory -ne "Security" -or
        $ResourceGroup.GroupScope -ne "DomainLocal" -or
        $ResourceGroup.GroupCategory -ne "Security") {

        throw "Incorrect group configuration: $Department"
    }

    if ($Users.Count -ne 10) {
        throw "Unexpected employee count: $Department"
    }

    Write-Host "Validated: $Department" -ForegroundColor Cyan
}

# Assign employees and configure nested memberships.

foreach ($Department in $DepartmentMap.Keys) {

    $Code = $DepartmentMap[$Department]
    $GlobalGroup = "GG-$Code-Users"
    $ResourceGroup = "DL-$Code-Share-Modify"

    $Users = @(Get-ADUser -Filter * `
        -SearchBase "OU=$Department,$BaseOU")

    Add-ADGroupMember -Identity $GlobalGroup -Members $Users

    Add-ADGroupMember -Identity $ResourceGroup `
        -Members $GlobalGroup

    Write-Host "Configured: $Department" -ForegroundColor Green
}

# Verify direct and recursive memberships.

foreach ($Department in $DepartmentMap.Keys) {

    $Code = $DepartmentMap[$Department]

    [PSCustomObject]@{
        Department = $Department
        GlobalMembers = @(Get-ADGroupMember "GG-$Code-Users").Count
        ResourceDirectMembers = @(Get-ADGroupMember "DL-$Code-Share-Modify").Count
        ResourceRecursiveMembers = @(Get-ADGroupMember "DL-$Code-Share-Modify" -Recursive).Count
    }
}
