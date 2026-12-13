<#
.SYNOPSIS
    Installed software audit.
.DESCRIPTION
    Lists installed applications and versions.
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
Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* 2>$null | Where-Object DisplayName | Select-Object DisplayName, DisplayVersion | Sort-Object DisplayName | Select-Object -First 40