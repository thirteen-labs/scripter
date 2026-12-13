<#
.SYNOPSIS
    Suspicious startup audit.
.DESCRIPTION
    Reviews unusual startup entries for investigation.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([switch]$WhatIf)
Get-CimInstance Win32_StartupCommand | Where-Object { $_.Command -notmatch 'Microsoft|Windows' } | Select-Object Name, Command, Location