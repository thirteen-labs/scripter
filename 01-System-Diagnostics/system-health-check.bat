@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0system-health-check.ps1" %*
pause
