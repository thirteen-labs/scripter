@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0driver-backup.ps1" %*
pause
