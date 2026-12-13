<#
.SYNOPSIS
    File search utility.
.DESCRIPTION
    Searches files by name, extension, size and date.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([string]$Path='.', [string]$Name='*')
Get-ChildItem $Path -Recurse -Filter $Name -ErrorAction SilentlyContinue | Select-Object FullName, Length, LastWriteTime | Select-Object -First 50