<#
.SYNOPSIS
    Port process mapper.
.DESCRIPTION
    Maps listening ports to their associated processes.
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
Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue | Select-Object LocalPort, OwningProcess | ForEach-Object {
    $p = Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue
    [PSCustomObject]@{ Port=$_.LocalPort; Process=$p.ProcessName; PID=$_.OwningProcess }
} | Sort-Object Port | Format-Table -AutoSize