@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0network-diagnostic-report.ps1" %*
pause
