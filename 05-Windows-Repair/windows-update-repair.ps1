<#
.SYNOPSIS
    Windows Update repair.
.DESCRIPTION
    Diagnoses common Windows Update problems.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only diagnostics.
#>
param([switch]$WhatIf)
Get-Service wuauserv, bits, cryptsvc | Select-Object Name, Status, StartType