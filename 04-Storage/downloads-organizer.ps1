<#
.SYNOPSIS
    Downloads organizer.
.DESCRIPTION
    Organizes Downloads into file-type folders.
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
$src = Join-Path $env:USERPROFILE 'Downloads'
Write-Host "downloads-organizer: planned for $src"