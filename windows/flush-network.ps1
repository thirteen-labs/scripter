# flush-network.ps1 — flushes DNS cache and resets Winsock.
# Run as Administrator: powershell -ExecutionPolicy Bypass -File windows\flush-network.ps1

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { Write-Error "Run as Administrator."; exit 1 }

ipconfig /flushdns
netsh winsock reset
netsh int ip reset
Write-Host "Done. Restart your PC to apply."
