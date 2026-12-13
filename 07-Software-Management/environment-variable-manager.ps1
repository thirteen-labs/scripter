<#
.SYNOPSIS
    Environment variable manager.
.DESCRIPTION
    Views and manages environment variables.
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
Get-ChildItem Env: | Sort-Object Name | Format-Table -AutoSize