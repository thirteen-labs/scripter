@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0pc-maintenance-dashboard.ps1" %*
pause
