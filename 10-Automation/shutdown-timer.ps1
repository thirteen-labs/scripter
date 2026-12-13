<#
.SYNOPSIS
    Shutdown timer.
.DESCRIPTION
    Schedules a shutdown with cancellation support.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([int]$Minutes=30)
$ans = Read-Host "Schedule shutdown in $Minutes min? (y/N)"
if ($ans -match '^[yY]$') { shutdown /s /t ($Minutes*60) }