<#
.SYNOPSIS
    One-click PC diagnostic.
.DESCRIPTION
    Runs a collection of diagnostics and generates a report.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIRES
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([switch]$WhatIf)
Write-Host "=== One-Click PC Diagnostic ==="
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "OS: $($os.Caption) $($os.Version)"
Write-Host "RAM free: $([math]::Round($os.FreePhysicalMemory/1MB,1)) GB"
Get-PSDrive -PSProvider FileSystem | Select-Object Name, @{N='FreeGB';E={[math]::Round($_.Free/1GB,2)}} | Format-Table -AutoSize
Write-Host "Done."