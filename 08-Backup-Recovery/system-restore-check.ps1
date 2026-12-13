<#
.SYNOPSIS
    System restore check.
.DESCRIPTION
    Checks restore-point availability and configuration.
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
Get-ComputerRestorePoint -ErrorAction SilentlyContinue | Select-Object -First 10 Description, CreationTime | Format-Table -AutoSize