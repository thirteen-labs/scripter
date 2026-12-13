<#
.SYNOPSIS
    Git environment check.
.DESCRIPTION
    Checks Git installation, configuration and version.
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
if (Get-Command git -ErrorAction SilentlyContinue) { git --version; git config --get user.name; git config --get user.email } else { Write-Host "Git not found." }