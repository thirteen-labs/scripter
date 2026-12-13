<#
.SYNOPSIS
    Restart manager.
.DESCRIPTION
    Schedules or initiates a controlled restart.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([int]$Minutes=0)
$ans = Read-Host "Restart now/in $Minutes min? (y/N)"
if ($ans -match '^[yY]$') {
    if ($Minutes -gt 0) { shutdown /r /t ($Minutes*60) } else { Restart-Computer -Force }
}