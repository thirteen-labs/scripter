# restart-process.ps1 — stops a process by name and starts it again.
# Run: powershell -ExecutionPolicy Bypass -File windows\restart-process.ps1 -Name notepad

param([Parameter(Mandatory=$true)][string]$Name)

$procs = Get-Process -Name $Name -ErrorAction SilentlyContinue
if ($procs) {
    $procs | Stop-Process -Force
    Write-Host "Stopped $Name."
    Start-Sleep -Seconds 1
}

# Try to find the exe path from a running instance is gone; ask user if not found
$exe = (Get-Command "$Name.exe" -ErrorAction SilentlyContinue).Source
if (-not $exe) {
    $exe = Read-Host "Enter full path to $Name.exe"
}
Start-Process $exe
Write-Host "Started $Name."
