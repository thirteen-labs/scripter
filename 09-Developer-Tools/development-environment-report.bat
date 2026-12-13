@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0development-environment-report.ps1" %*
pause
