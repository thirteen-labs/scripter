@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0documents-backup.ps1" %*
pause
