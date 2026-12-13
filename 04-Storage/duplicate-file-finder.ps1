<#
.SYNOPSIS
    Duplicate file finder.
.DESCRIPTION
    Detects duplicate files using hashes.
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
Get-ChildItem $Path -Recurse -File -ErrorAction SilentlyContinue | Get-FileHash | Group-Object Hash | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Group.Path }