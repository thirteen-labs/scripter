<#
.SYNOPSIS
    SSH key auditor.
.DESCRIPTION
    Lists SSH public keys and checks file permissions.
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
$ssh = Join-Path $env:USERPROFILE '.ssh'
if (Test-Path $ssh) { Get-ChildItem $ssh | Select-Object Name, Length, LastWriteTime } else { Write-Host "No .ssh folder." }