@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0firewall-audit.ps1" %*
pause
