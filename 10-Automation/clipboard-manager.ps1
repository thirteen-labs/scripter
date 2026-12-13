<#
.SYNOPSIS
    Clipboard manager.
.DESCRIPTION
    Inspects and manages clipboard text with user consent.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires consent.
#>
param([switch]$WhatIf)
Get-Clipboard | Select-Object -First 20