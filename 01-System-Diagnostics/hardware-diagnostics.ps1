<#
.SYNOPSIS
    Hardware diagnostics.
.DESCRIPTION
    Checks available hardware status and device errors.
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
Get-PnpDevice | Where-Object { $_.Status -ne 'OK' } | Select-Object Class, FriendlyName, Status
Write-Host "Done."