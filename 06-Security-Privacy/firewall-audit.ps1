<#
.SYNOPSIS
    Firewall audit.
.DESCRIPTION
    Reviews Windows Firewall profiles and rules.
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
Get-NetFirewallProfile | Select-Object Name, Enabled | Format-Table -AutoSize