<#
.SYNOPSIS
    IP configuration repair.
.DESCRIPTION
    Helps renew DHCP configuration and repair common IP issues.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+ (admin)
.SAFETY
    Non-destructive.
#>
param([switch]$WhatIf)
ipconfig /release
ipconfig /renew
ipconfig /flushdns
Write-Host "Done."