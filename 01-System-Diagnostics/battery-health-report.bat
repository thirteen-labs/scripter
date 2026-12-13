@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0battery-health-report.ps1" %*
pause
