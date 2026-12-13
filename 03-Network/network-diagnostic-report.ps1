<#
.SYNOPSIS
    Network diagnostic report.
.DESCRIPTION
    Collects IP, DNS, gateway, adapter and connectivity information.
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
ipconfig /all
Write-Host "---"
Get-NetAdapter | Select-Object Name, Status, LinkSpeed