<#
.SYNOPSIS
    Empty folder finder.
.DESCRIPTION
    Identifies empty directories.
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
Get-ChildItem $Path -Recurse -Directory -ErrorAction SilentlyContinue | Where-Object { -not (Get-ChildItem $_.FullName) } | Select-Object FullName