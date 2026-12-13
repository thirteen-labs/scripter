<#
.SYNOPSIS
    Application uninstaller.
.DESCRIPTION
    Helps uninstall applications through supported uninstallers.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([string]$Name)
if (-not $Name) { Write-Host "Usage: -Name app"; exit }
Write-Host "application-uninstaller: planned for $Name"