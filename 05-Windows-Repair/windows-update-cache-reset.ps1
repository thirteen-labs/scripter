<#
.SYNOPSIS
    Windows Update cache reset.
.DESCRIPTION
    Resets Windows Update download cache with safeguards.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+ (admin)
.SAFETY
    Requires confirmation.
#>
param([switch]$WhatIf)
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { Write-Error "Run as Administrator."; exit 1 }
$ans = Read-Host "Reset Windows Update cache? (y/N)"
if ($ans -match '^[yY]$') {
    Stop-Service wuauserv, bits -Force -ErrorAction SilentlyContinue
    Remove-Item "$env:WINDIR\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
    Start-Service wuauserv, bits
    Write-Host "Done."
}