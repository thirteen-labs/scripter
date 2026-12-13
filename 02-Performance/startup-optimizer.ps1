<#
.SYNOPSIS
    Startup optimizer.
.DESCRIPTION
    Helps users review and disable unnecessary startup applications.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only listing. No changes made.
#>
param([switch]$WhatIf)
Get-CimInstance Win32_StartupCommand | Select-Object Name, Command, Location | Format-Table -AutoSize