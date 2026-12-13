<#
.SYNOPSIS
    Folder synchronizer.
.DESCRIPTION
    Synchronizes selected folders with configurable rules.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([string]$Source, [string]$Dest)
if (-not $Source -or -not $Dest) { Write-Host "Usage: -Source a -Dest b"; exit }
Write-Host "folder-synchronizer: planned for $Source -> $Dest"