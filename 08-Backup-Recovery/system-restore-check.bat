@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0system-restore-check.ps1" %*
pause
