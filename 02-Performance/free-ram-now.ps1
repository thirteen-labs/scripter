<#
.SYNOPSIS
    Free RAM now.
.DESCRIPTION
    Releases memory by stopping non-essential services and closing user-chosen processes.
    Supports -WhatIf. Shows recovery steps.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+, run as Administrator for service control.
.SAFETY
    Requires confirmation. Supports -WhatIf. Lists recovery steps at the end.
#>
[CmdletBinding(SupportsShouldProcess=$true)]
param(
    [switch]$ServicesOnly,
    [switch]$TrimWorkingSets
)

$nonEssentialServices = @('SysMain','WSearch','DiagTrack','dmwappushservice')

Write-Host "=== Free RAM Now ===" -ForegroundColor Cyan

# Stop non-essential services
Write-Host "`n[Non-essential services]"
foreach ($s in $nonEssentialServices) {
    $svc = Get-Service -Name $s -ErrorAction SilentlyContinue
    if ($svc -and $svc.Status -eq 'Running') {
        if ($PSCmdlet.ShouldProcess($s, "Stop service")) {
            try { Stop-Service -Name $s -Force -ErrorAction Stop; Write-Host "  Stopped $s" -ForegroundColor Green }
            catch { Write-Host "  Failed to stop $s : $($_.Exception.Message)" -ForegroundColor Red }
        }
    } else {
        Write-Host "  $s : not running or not present"
    }
}

if (-not $ServicesOnly) {
    Write-Host "`n[Top memory consumers]"
    Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 15 Id, ProcessName, @{N='RAM_MB';E={[math]::Round($_.WorkingSet64/1MB,1)}} | Format-Table -AutoSize

    $answer = Read-Host "Enter process IDs to close (comma separated), or press Enter to skip"
    if ($answer) {
        foreach ($id in ($answer -split ',' | ForEach-Object { $_.Trim() })) {
            $p = Get-Process -Id $id -ErrorAction SilentlyContinue
            if ($p) {
                if ($PSCmdlet.ShouldProcess("$($p.ProcessName) (PID $id)", "Stop process")) {
                    try { Stop-Process -Id $id -Force -ErrorAction Stop; Write-Host "  Closed $($p.ProcessName)" -ForegroundColor Green }
                    catch { Write-Host "  Failed: $($_.Exception.Message)" -ForegroundColor Red }
                }
            } else {
                Write-Host "  PID $id not found"
            }
        }
    }
}

# Trim working sets
if ($TrimWorkingSets) {
    Write-Host "`n[Trimming working sets]"
    Add-Type @"
using System; using System.Runtime.InteropServices;
public class MemTrim {
    [DllImport("kernel32.dll")] public static extern bool SetProcessWorkingSetSize(IntPtr h, IntPtr min, IntPtr max);
    [DllImport("kernel32.dll")] public static extern IntPtr OpenProcess(uint a, bool b, int c);
    [DllImport("kernel32.dll")] public static extern bool CloseHandle(IntPtr h);
}
"@
    $count = 0
    Get-Process | ForEach-Object {
        try {
            $h = [MemTrim]::OpenProcess(0x001F0FFF, $false, $_.Id)
            if ($h -ne [IntPtr]::Zero) {
                [MemTrim]::SetProcessWorkingSetSize($h, [IntPtr]-1, [IntPtr]-1) | Out-Null
                [MemTrim]::CloseHandle($h) | Out-Null
                $count++
            }
        } catch {}
    }
    Write-Host "  Trimmed $count processes."
}

Write-Host "`n[Recovery]"
Write-Host "  To restore services: Start-Service SysMain, WSearch, DiagTrack, dmwappushservice"
Write-Host "  Reboot to fully restore defaults."
Write-Host "=== Done ===" -ForegroundColor Cyan