<#
.SYNOPSIS
    Startup audit.
.DESCRIPTION
    Lists programs configured to launch at startup.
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
Get-CimInstance Win32_StartupCommand | Select-Object Name, Command, Location
Write-Host "Done."