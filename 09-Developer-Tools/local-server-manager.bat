@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0local-server-manager.ps1" %*
pause
