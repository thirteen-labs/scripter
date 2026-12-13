# clear-print-queue.ps1 — clears all printer queues.
# Run as Administrator: powershell -ExecutionPolicy Bypass -File windows\clear-print-queue.ps1

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { Write-Error "Run as Administrator."; exit 1 }

Stop-Service -Name Spooler -Force
Remove-Item -Path "$env:WINDIR\System32\spool\PRINTERS\*" -Force -ErrorAction SilentlyContinue
Start-Service -Name Spooler
Write-Host "Print queues cleared."
