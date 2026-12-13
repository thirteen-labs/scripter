<#
.SYNOPSIS
    Wi-Fi profile manager.
.DESCRIPTION
    Lists, inspects and manages saved Wi-Fi profiles.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only listing.
#>
param([switch]$WhatIf)
netsh wlan show profiles