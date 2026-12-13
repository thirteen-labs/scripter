@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0environment-variable-manager.ps1" %*
pause
