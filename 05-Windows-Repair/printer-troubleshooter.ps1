<#
.SYNOPSIS
    Printer troubleshooter.
.DESCRIPTION
    Checks printer services, queues and common printing issues.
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
Get-Service Spooler | Select-Object Name, Status
Get-Printer -ErrorAction SilentlyContinue | Select-Object Name, PrinterStatus, JobCount