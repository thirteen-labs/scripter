<#
.SYNOPSIS
    Default app manager.
.DESCRIPTION
    Inspects default application associations.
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
Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\Shell\Associations\UrlAssociations\*' 2>$null | Select-Object -First 20 PSChildName