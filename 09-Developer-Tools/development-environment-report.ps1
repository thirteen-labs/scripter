<#
.SYNOPSIS
    Development environment report.
.DESCRIPTION
    Generates a development machine configuration report.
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
Write-Host "Git:"; if (Get-Command git -ErrorAction SilentlyContinue) { git --version } else { "not found" }
Write-Host "Node:"; if (Get-Command node -ErrorAction SilentlyContinue) { node --version } else { "not found" }
Write-Host "Python:"; if (Get-Command python -ErrorAction SilentlyContinue) { python --version } else { "not found" }
Write-Host "Docker:"; if (Get-Command docker -ErrorAction SilentlyContinue) { docker --version } else { "not found" }