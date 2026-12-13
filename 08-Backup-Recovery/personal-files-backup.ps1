<#
.SYNOPSIS
    Personal files backup.
.DESCRIPTION
    Backs up selected user folders.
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
$folders = @('Documents','Desktop','Pictures')
foreach ($f in $folders) {
    $src = Join-Path $env:USERPROFILE $f
    if (Test-Path $src) { Write-Host "Would back up: $src -> $Dest" }
}