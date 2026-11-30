# DuceTech Enterprise Infrastructure Lab
# Phase 04 - Departmental File Share Deployment
# Intended for newly created lab resources only.
# Do not execute against existing production resources.
# Consolidated script - not independently execution-tested.

#Requires -RunAsAdministrator
#Requires -Modules ActiveDirectory, SmbShare

$ErrorActionPreference = "Stop"

$ShareRoot = "C:\DuceTech\Shares"
$Departments = @("IT","HR","Finance","Sales","Operations")

# Validate prerequisites before making changes.

if ($env:COMPUTERNAME -ne "DT-DC01") {
    throw "This script is intended for DT-DC01 only."
}

foreach ($Department in $Departments) {

    $Group = Get-ADGroup "DL-$Department-Share-Modify"

    if ($Group.GroupScope -ne "DomainLocal" -or
        $Group.GroupCategory -ne "Security") {

        throw "Invalid resource group: $Department"
    }

    if (Get-SmbShare -Name $Department -ErrorAction SilentlyContinue) {
        throw "Share already exists: $Department"
    }

    if (Test-Path "$ShareRoot\$Department") {
        throw "Departmental folder already exists: $Department"
    }
}

# Create the departmental storage directory.

New-Item -Path $ShareRoot -ItemType Directory -Force | Out-Null

foreach ($Department in $Departments) {

    $Path = "$ShareRoot\$Department"

    New-Item -Path $Path -ItemType Directory | Out-Null

    # Configure explicit NTFS permissions.

    $Acl = Get-Acl -Path $Path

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

    Set-Acl -Path $Path -AclObject $Acl

    # Publish the secured folder over SMB.

    New-SmbShare `
        -Name $Department `
        -Path $Path `
        -FullAccess "BUILTIN\Administrators" `
        -ChangeAccess "DUCETECH\DL-$Department-Share-Modify" `
        -FolderEnumerationMode AccessBased | Out-Null

    Write-Host "Deployed: \\DT-DC01\$Department" -ForegroundColor Green
}

# Verify share configuration and permissions.

Get-SmbShare -Name $Departments |
Format-Table Name, Path, FolderEnumerationMode -AutoSize

foreach ($Department in $Departments) {

    Write-Host "`nDepartment: $Department" -ForegroundColor Cyan

    (Get-Acl "$ShareRoot\$Department").Access |
    Format-Table IdentityReference, FileSystemRights, AccessControlType, IsInherited -AutoSize

    Get-SmbShareAccess -Name $Department |
    Format-Table AccountName, AccessControlType, AccessRight -AutoSize
}
