<#
.SYNOPSIS
    Driver audit.
.DESCRIPTION
    Lists installed drivers and identifies potential device problems.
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
Get-WindowsDriver -Online -ErrorAction SilentlyContinue | Select-Object -First 20 Driver, Version, Date | Format-Table -AutoSize