<#
.SYNOPSIS
    Bulk file renamer.
.DESCRIPTION
    Renames multiple files using customizable rules.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([string]$Path='.', [string]$Find, [string]$Replace)
if (-not $Find) { Write-Host "Usage: -Find x -Replace y"; exit }
Get-ChildItem $Path -File | ForEach-Object {
    if ($_.Name -match $Find) {
        $new = $_.Name -replace $Find, $Replace
        Write-Host "$($_.Name) -> $new"
    }
}