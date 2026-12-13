<#
.SYNOPSIS
    Internet connection test.
.DESCRIPTION
    Tests connectivity to local and external destinations.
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
Test-Connection -ComputerName 8.8.8.8 -Count 2 | Select-Object Address, ResponseTime, Status