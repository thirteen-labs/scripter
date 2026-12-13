<#
.SYNOPSIS
    Developer cache cleaner.
.DESCRIPTION
    Finds selected package-manager and build caches.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([switch]$WhatIf)
$paths = @("$env:LOCALAPPDATA\npm-cache","$env:USERPROFILE\.nuget","$env:USERPROFILE\.gradle")
foreach ($p in $paths) { if (Test-Path $p) { Write-Host "Found cache: $p" } }