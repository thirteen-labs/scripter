@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0disk-health-check.ps1" %*
pause
