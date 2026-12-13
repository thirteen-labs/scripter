@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0winget-package-updater.ps1" %*
pause
