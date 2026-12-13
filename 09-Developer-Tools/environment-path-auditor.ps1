<#
.SYNOPSIS
    Environment PATH auditor.
.DESCRIPTION
    Checks PATH entries for invalid or duplicate locations.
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
$entries = $env:PATH -split ';'
$entries | Group-Object | Where-Object { $_.Count -gt 1 } | ForEach-Object { Write-Host "Duplicate: $($_.Name)" }
$entries | Where-Object { $_ -and -not (Test-Path $_) } | ForEach-Object { Write-Host "Invalid: $_" }