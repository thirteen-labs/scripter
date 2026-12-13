<#
.SYNOPSIS
    Backup cleanup manager.
.DESCRIPTION
    Identifies outdated backups according to retention rules.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([string]$Path, [int]$KeepDays=30)
if (-not $Path) { Write-Host "Usage: -Path folder"; exit }
$cutoff = (Get-Date).AddDays(-$KeepDays)
Get-ChildItem $Path -File -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -lt $cutoff } | Select-Object FullName, LastWriteTime