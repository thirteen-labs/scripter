<#
.SYNOPSIS
    Folder size analyzer.
.DESCRIPTION
    Calculates folder sizes and identifies storage hotspots.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([string]$Path='.')
Get-ChildItem $Path -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    $size = (Get-ChildItem $_.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    [PSCustomObject]@{ Folder=$_.FullName; SizeMB=[math]::Round($size/1MB,1) }
} | Sort-Object SizeMB -Descending | Format-Table -AutoSize