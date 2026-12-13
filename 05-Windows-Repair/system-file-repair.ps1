<#
.SYNOPSIS
    System file repair (SFC).
.DESCRIPTION
    Runs System File Checker.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+ (admin)
.SAFETY
    Requires admin. Non-destructive repair.
#>
param([switch]$WhatIf)
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { Write-Error "Run as Administrator."; exit 1 }
sfc /scannow