@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0restart-manager.ps1" %*
pause
