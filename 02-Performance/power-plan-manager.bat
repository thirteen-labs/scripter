@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0power-plan-manager.ps1" %*
pause
