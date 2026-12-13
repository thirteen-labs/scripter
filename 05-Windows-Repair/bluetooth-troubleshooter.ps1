<#
.SYNOPSIS
    Bluetooth troubleshooter.
.DESCRIPTION
    Diagnoses Bluetooth adapter and service problems.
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
Get-Service bthserv -ErrorAction SilentlyContinue | Select-Object Name, Status
Get-PnpDevice -Class Bluetooth -ErrorAction SilentlyContinue | Select-Object FriendlyName, Status