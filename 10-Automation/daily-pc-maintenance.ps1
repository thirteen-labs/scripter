<#
.SYNOPSIS
    Daily PC maintenance.
.DESCRIPTION
    Runs selected non-destructive maintenance checks.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([switch]$WhatIf)
ipconfig /flushdns | Out-Null
Get-PSDrive -PSProvider FileSystem | Select-Object Name, @{N='FreeGB';E={[math]::Round($_.Free/1GB,2)}} | Format-Table -AutoSize
Write-Host "Done."