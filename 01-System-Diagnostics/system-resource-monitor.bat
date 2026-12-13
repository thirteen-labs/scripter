@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0system-resource-monitor.ps1" %*
pause
