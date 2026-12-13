<#
.SYNOPSIS
    Recycle bin manager.
.DESCRIPTION
    Inspects and optionally empties the Recycle Bin.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Requires confirmation.
#>
param([switch]$Empty)
if ($Empty) {
    $ans = Read-Host "Empty Recycle Bin? (y/N)"
    if ($ans -match '^[yY]$') { Clear-RecycleBin -Force -ErrorAction SilentlyContinue }
} else {
    $shell = New-Object -ComObject Shell.Application
    $rb = $shell.Namespace(0xA)
    Write-Host "Items in Recycle Bin: $($rb.Items().Count)"
}