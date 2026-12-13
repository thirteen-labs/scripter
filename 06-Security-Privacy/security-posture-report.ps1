<#
.SYNOPSIS
    Security posture report.
.DESCRIPTION
    Generates a security configuration overview.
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
Get-MpComputerStatus | Select-Object RealTimeProtectionEnabled, AntivirusEnabled
Get-NetFirewallProfile | Select-Object Name, Enabled
Write-Host "Done."