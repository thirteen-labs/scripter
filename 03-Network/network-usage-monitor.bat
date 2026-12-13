@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0network-usage-monitor.ps1" %*
pause
