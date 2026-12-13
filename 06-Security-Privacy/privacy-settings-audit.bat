@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0privacy-settings-audit.ps1" %*
pause
