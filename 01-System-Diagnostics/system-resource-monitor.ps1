<#
.SYNOPSIS
    System resource monitor.
.DESCRIPTION
    Monitors CPU, RAM, disk and network utilization.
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
for ($i=0; $i -lt 3; $i++) {
    $cpu = (Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average
    $os = Get-CimInstance Win32_OperatingSystem
    $ram = [math]::Round(($os.TotalVisibleMemorySize-$os.FreePhysicalMemory)/$os.TotalVisibleMemorySize*100,1)
    Write-Host ("CPU: {0}%  RAM: {1}%" -f $cpu,$ram)
    Start-Sleep -Seconds 2
}