<#
.SYNOPSIS
    Node environment check.
.DESCRIPTION
    Checks Node.js, npm and package manager availability.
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
if (Get-Command node -ErrorAction SilentlyContinue) { node --version } else { Write-Host "Node not found." }
if (Get-Command npm -ErrorAction SilentlyContinue) { npm --version }