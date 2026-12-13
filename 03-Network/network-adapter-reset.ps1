<#
.SYNOPSIS
    Network adapter reset.
.DESCRIPTION
    Restarts a selected network adapter.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+ (admin)
.SAFETY
    Requires confirmation.
#>
param([string]$Name)
if (-not $Name) { Get-NetAdapter | Select-Object Name, Status; exit }
$ans = Read-Host "Restart adapter $Name? (y/N)"
if ($ans -match '^[yY]$') { Restart-NetAdapter -Name $Name -Confirm:$false }