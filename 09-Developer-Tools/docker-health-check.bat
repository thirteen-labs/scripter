@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0docker-health-check.ps1" %*
pause
