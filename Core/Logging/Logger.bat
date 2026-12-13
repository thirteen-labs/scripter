@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Logger.ps1" %*
pause
