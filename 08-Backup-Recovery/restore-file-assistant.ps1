<#
.SYNOPSIS
    Restore file assistant.
.DESCRIPTION
    Helps locate and restore files from backups.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only listing.
#>
param([string]$Path)
if (-not $Path) { Write-Host "Usage: -Path folder"; exit }
Get-ChildItem $Path -Recurse -File -ErrorAction SilentlyContinue | Select-Object FullName, LastWriteTime | Sort-Object LastWriteTime -Descending | Select-Object -First 20