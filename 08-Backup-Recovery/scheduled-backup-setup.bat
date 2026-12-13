@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scheduled-backup-setup.ps1" %*
pause
