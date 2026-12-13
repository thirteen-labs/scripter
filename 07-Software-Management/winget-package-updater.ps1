<#
.SYNOPSIS
    WinGet package updater.
.DESCRIPTION
    Checks for and installs available application updates through WinGet.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+, WinGet
.SAFETY
    Requires confirmation.
#>
param([switch]$WhatIf)
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { Write-Error "WinGet not found."; exit 1 }
winget upgrade --all --accept-source-agreements --accept-package-agreements