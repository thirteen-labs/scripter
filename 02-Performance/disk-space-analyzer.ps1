<#
.SYNOPSIS
    Disk space analyzer.
.DESCRIPTION
    Shows free/used space per drive and lists the largest folders.
.AUTHOR
    PC Utility Library
.VERSION
    1.1.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
[CmdletBinding()]
param(
    [string]$Path = $env:SystemDrive,
    [int]$TopFolders = 15,
    [int]$TopFiles = 15
)

Write-Host "=== Disk Space Analyzer ===" -ForegroundColor Cyan

Write-Host "`n[Drives]"
Get-PSDrive -PSProvider FileSystem | ForEach-Object {
    $total = $_.Used + $_.Free
    $pct = if ($total -gt 0) { [math]::Round($_.Used / $total * 100, 1) } else { 0 }
    $status = if ($_.Free -lt 10GB) { "LOW" } else { "OK" }
    Write-Host ("  {0}: {1,8} GB free of {2,8} GB ({3}% used) [{4}]" -f $_.Name, [math]::Round($_.Free/1GB,2), [math]::Round($total/1GB,2), $pct, $status)
}

if (-not (Test-Path $Path)) { Write-Error "Path not found: $Path"; exit 1 }

Write-Host "`n[Top Folders in $Path]"
Get-ChildItem $Path -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    $size = (Get-ChildItem $_.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    [PSCustomObject]@{ Folder = $_.Name; SizeGB = [math]::Round($size / 1GB, 2) }
} | Sort-Object SizeGB -Descending | Select-Object -First $TopFolders | Format-Table -AutoSize

Write-Host "[Top Files in $Path]"
Get-ChildItem $Path -Recurse -File -ErrorAction SilentlyContinue | Sort-Object Length -Descending | Select-Object -First $TopFiles FullName, @{N='SizeMB';E={[math]::Round($_.Length/1MB,1)}} | Format-Table -AutoSize

Write-Host "=== Done ===" -ForegroundColor Cyan