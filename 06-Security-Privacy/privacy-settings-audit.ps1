<#
.SYNOPSIS
    Privacy settings audit.
.DESCRIPTION
    Reports selected Windows privacy settings.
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
$key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy'
if (Test-Path $key) { Get-ItemProperty $key } else { Write-Host "No privacy key found." }