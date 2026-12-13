# show-info.ps1 — prints hostname, current user, and IP addresses.
# Run: powershell -ExecutionPolicy Bypass -File windows\show-info.ps1

Write-Host "Hostname: $env:COMPUTERNAME"
Write-Host "User:     $env:USERNAME"
Write-Host "IPs:"
Get-NetIPAddress -AddressFamily IPv4 |
    Where-Object { $_.IPAddress -notlike "127.*" } |
    Select-Object -ExpandProperty IPAddress |
    ForEach-Object { Write-Host "  $_" }
