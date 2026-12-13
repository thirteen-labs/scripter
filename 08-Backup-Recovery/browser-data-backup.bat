@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0browser-data-backup.ps1" %*
pause
