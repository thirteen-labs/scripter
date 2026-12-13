@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0restore-point-manager.ps1" %*
pause
