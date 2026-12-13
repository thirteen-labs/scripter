@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-update-cache-reset.ps1" %*
pause
