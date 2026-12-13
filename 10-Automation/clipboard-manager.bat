@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0clipboard-manager.ps1" %*
pause
