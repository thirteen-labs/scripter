<#
.SYNOPSIS
    Windows system health check.
.DESCRIPTION
    Checks overall Windows health: OS, disk, memory, key services, recent errors, pending reboot.
.AUTHOR
    PC Utility Library
.VERSION
    1.1.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only. No changes made.
#>
[CmdletBinding()]
param()

Write-Host "=== System Health Check ===" -ForegroundColor Cyan

# OS
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "`n[OS]"
Write-Host "  $($os.Caption) $($os.Version) ($($os.OSArchitecture))"
Write-Host "  Last boot: $($os.LastBootUpTime)"
Write-Host "  Uptime: $([math]::Round(((Get-Date) - $os.LastBootUpTime).TotalHours,1)) hours"

# Memory
$totalRam = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$freeRam = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
$usedRam = [math]::Round($totalRam - $freeRam, 2)
Write-Host "`n[Memory]"
Write-Host "  Total: $totalRam GB  Used: $usedRam GB  Free: $freeRam GB"

# Disks
Write-Host "`n[Disks]"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $free = [math]::Round($_.FreeSpace / 1GB, 2)
    $total = [math]::Round($_.Size / 1GB, 2)
    $pct = if ($total -gt 0) { [math]::Round(($total - $free) / $total * 100, 1) } else { 0 }
    $status = if ($free -lt 10) { "LOW" } elseif ($pct -gt 90) { "HIGH" } else { "OK" }
    Write-Host "  $($_.DeviceID)  $free GB free of $total GB  ($pct% used) [$status]"
}

# Physical disk health
Write-Host "`n[Physical Disk Health]"
Get-PhysicalDisk -ErrorAction SilentlyContinue | ForEach-Object {
    Write-Host "  $($_.FriendlyName): $($_.HealthStatus)"
}

# Key services
Write-Host "`n[Key Services]"
$svcs = 'wuauserv','bits','cryptsvc','Spooler','Audiosrv','BFE','Dnscache'
Get-Service $svcs -ErrorAction SilentlyContinue | ForEach-Object {
    $color = if ($_.Status -eq 'Running') { 'Green' } else { 'Red' }
    Write-Host "  $($_.Name): $($_.Status)" -ForegroundColor $color
}

# Recent errors (last 24h)
Write-Host "`n[Recent System Errors (24h)]"
$cutoff = (Get-Date).AddHours(-24)
$errs = Get-WinEvent -FilterHashtable @{LogName='System'; Level=2; StartTime=$cutoff} -ErrorAction SilentlyContinue
if ($errs) { $errs | Select-Object -First 5 TimeCreated, Id, Message | ForEach-Object { Write-Host "  $($_.TimeCreated) - $($_.Message.Substring(0,[math]::Min(80,$_.Message.Length)))" } }
else { Write-Host "  None." }

# Pending reboot
Write-Host "`n[Pending Reboot]"
$reboot = $false
if (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending') { $reboot = $true }
if (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired') { $reboot = $true }
Write-Host "  $(if ($reboot) { 'Yes - reboot required' } else { 'No' })"

Write-Host "`n=== Done ===" -ForegroundColor Cyan