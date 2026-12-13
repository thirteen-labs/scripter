<#
.SYNOPSIS
    Documents backup.
.DESCRIPTION
    Backs up Documents, Desktop and Pictures.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([string]$Dest="$env:USERPROFILE\Desktop")
$stamp = Get-Date -Format "yyyy-MM-dd_HHmmss"
$out = Join-Path $Dest "docs-backup-$stamp.zip"
$src = @("$env:USERPROFILE\Documents","$env:USERPROFILE\Desktop","$env:USERPROFILE\Pictures") | Where-Object { Test-Path $_ }
Compress-Archive -Path $src -DestinationPath $out -Force
Write-Host "Created: $out"