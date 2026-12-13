<#
.SYNOPSIS
    PC maintenance dashboard.
.DESCRIPTION
    Presents system status and available maintenance actions.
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
$cpu = (Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average
$os = Get-CimInstance Win32_OperatingSystem
$ram = [math]::Round(($os.TotalVisibleMemorySize-$os.FreePhysicalMemory)/$os.TotalVisibleMemorySize*100,1)
Write-Host "CPU: $cpu%  RAM: $ram%"
Get-PSDrive -PSProvider FileSystem | Select-Object Name, @{N='FreeGB';E={[math]::Round($_.Free/1GB,2)}} | Format-Table -AutoSize