<#
.SYNOPSIS
    WinGet software installer.
.DESCRIPTION
    Installs applications from configured WinGet sources.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+, WinGet
.SAFETY
    Requires confirmation.
#>
param([string]$Package)
if (-not $Package) { Write-Host "Usage: -Package <id>"; exit }
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { Write-Error "WinGet not found."; exit 1 }
$ans = Read-Host "Install $Package via WinGet? (y/N)"
if ($ans -match '^[yY]$') { winget install --id $Package --accept-source-agreements --accept-package-agreements }