<#
.SYNOPSIS
    Battery health report.
.DESCRIPTION
    Generates a laptop battery health report.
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
powercfg /batteryreport /output "$env:TEMP\battery-report.html" 2>$null
Write-Host "Report: $env:TEMP\battery-report.html"