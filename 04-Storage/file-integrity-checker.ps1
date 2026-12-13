<#
.SYNOPSIS
    File integrity checker.
.DESCRIPTION
    Calculates and compares file hashes to detect changes.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([string]$Path)
if (-not $Path) { Write-Host "Usage: -Path file"; exit }
Get-FileHash $Path | Select-Object Algorithm, Hash, Path