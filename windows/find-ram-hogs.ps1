# find-ram-hogs.ps1 — find RAM-heavy background processes and stop the safe ones.
# Run: powershell -ExecutionPolicy Bypass -File windows\find-ram-hogs.ps1
# Only stops user apps. OS-critical processes are never stopped.

param(
    [int]$ThresholdMB = 200,
    [switch]$Auto
)

$protected = @(
    'System','Idle','svchost','csrss','lsass','services','wininit','winlogon',
    'smss','dwm','explorer','taskhostw','sihost','fontdrvhost','Registry',
    'Memory Compression','MsMpEng','SecurityHealthService','SearchIndexer',
    'WmiPrvSE','spoolsv','dllhost','conhost','RuntimeBroker'
)

$procs = Get-Process |
    Where-Object { $_.WorkingSet64 -gt ($ThresholdMB * 1MB) } |
    Sort-Object WorkingSet64 -Descending

if (-not $procs) {
    Write-Host "No processes above $ThresholdMB MB."
    exit 0
}

$procs | Select-Object @{N='Name';E={$_.ProcessName}},
    @{N='PID';E={$_.Id}},
    @{N='RAM(MB)';E={[math]::Round($_.WorkingSet64/1MB,1)}} |
    Format-Table -AutoSize

$safe = $procs | Where-Object { $protected -notcontains $_.ProcessName }

if (-not $safe) {
    Write-Host "Only protected/OS processes found. Nothing to stop."
    exit 0
}

Write-Host "Safe to stop:"
$safe | ForEach-Object { Write-Host "  $($_.ProcessName) (PID $($_.Id))" }

if ($Auto) {
    $answer = 'y'
} else {
    $answer = Read-Host "Stop these? (y/N)"
}

if ($answer -match '^[yY]$') {
    foreach ($p in $safe) {
        try {
            Stop-Process -Id $p.Id -Force -ErrorAction Stop
            Write-Host "Stopped $($p.ProcessName) (PID $($p.Id))."
        } catch {
            Write-Warning "Could not stop $($p.ProcessName): $_"
        }
    }
} else {
    Write-Host "Nothing stopped."
}
