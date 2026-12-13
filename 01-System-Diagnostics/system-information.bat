@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0system-information.ps1" %*
pause
