<#
.SYNOPSIS
    Broken shortcut finder.
.DESCRIPTION
    Finds shortcuts pointing to missing targets.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([string]$Path=$env:USERPROFILE)
$shell = New-Object -ComObject WScript.Shell
Get-ChildItem $Path -Recurse -Filter *.lnk -ErrorAction SilentlyContinue | ForEach-Object {
    $sc = $shell.CreateShortcut($_.FullName)
    if (-not (Test-Path $sc.TargetPath)) { $_.FullName }
}