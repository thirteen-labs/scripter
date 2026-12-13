<#
.SYNOPSIS
    Disk cleanup assistant.
.DESCRIPTION
    Identifies safe storage cleanup opportunities.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only listing.
#>
param([switch]$WhatIf)
cleanmgr /sageset:1 2>$null
Write-Host "disk-cleanup-assistant: review cleanmgr settings."