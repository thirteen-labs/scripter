@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0default-app-manager.ps1" %*
pause
