@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0application-uninstaller.ps1" %*
pause
