<#
.SYNOPSIS
    Local server manager.
.DESCRIPTION
    Lists and manages selected local development services.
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
Get-Service | Where-Object { $_.Name -match 'mysql|postgres|mongo|redis|apache|iis|nginx' } | Select-Object Name, Status | Format-Table -AutoSize