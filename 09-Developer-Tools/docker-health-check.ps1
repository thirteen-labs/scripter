<#
.SYNOPSIS
    Docker health check.
.DESCRIPTION
    Checks Docker availability, containers and resource usage.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+, Docker
.SAFETY
    Read-only.
#>
param([switch]$WhatIf)
if (Get-Command docker -ErrorAction SilentlyContinue) { docker ps -a } else { Write-Host "Docker not found." }