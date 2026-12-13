@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0backup-cleanup-manager.ps1" %*
pause
