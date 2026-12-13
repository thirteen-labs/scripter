<#
.SYNOPSIS
    Scheduled task manager.
.DESCRIPTION
    Lists, creates and manages scheduled tasks.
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
Get-ScheduledTask | Where-Object { $_.State -ne 'Disabled' } | Select-Object TaskName, State | Select-Object -First 30