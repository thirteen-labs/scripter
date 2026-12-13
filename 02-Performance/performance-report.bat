@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0performance-report.ps1" %*
pause
