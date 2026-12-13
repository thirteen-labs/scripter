<#
.SYNOPSIS
    Password policy check.
.DESCRIPTION
    Reports local password policy settings.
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
net accounts