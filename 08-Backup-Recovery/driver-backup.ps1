<#
.SYNOPSIS
    Driver backup.
.DESCRIPTION
    Exports third-party installed drivers.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+ (admin)
.SAFETY
    Read-only export.
#>
param([string]$Dest="$env:USERPROFILE\Desktop\drivers")
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { Write-Error "Run as Administrator."; exit 1 }
Export-WindowsDriver -Online -Destination $Dest -ErrorAction SilentlyContinue
Write-Host "Exported to $Dest"