<#
.SYNOPSIS
    Power plan manager.
.DESCRIPTION
    Displays and switches Windows power plans.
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
powercfg /list