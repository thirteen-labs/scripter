@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0printer-troubleshooter.ps1" %*
pause
