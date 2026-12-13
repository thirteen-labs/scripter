<#
.SYNOPSIS
    Background app auditor.
.DESCRIPTION
    Reports background applications and their resource usage.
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
Get-Process | Where-Object { -not $_.MainWindowHandle } | Sort-Object WorkingSet64 -Descending | Select-Object -First 20 Name, Id, @{N='RAM(MB)';E={[math]::Round($_.WorkingSet64/1MB,1)}} | Format-Table -AutoSize