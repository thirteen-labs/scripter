<#
.SYNOPSIS
    Python environment check.
.DESCRIPTION
    Checks Python installations and PATH configuration.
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
if (Get-Command python -ErrorAction SilentlyContinue) { python --version } else { Write-Host "Python not found." }
$env:PATH -split ';' | Where-Object { $_ -match 'Python' }