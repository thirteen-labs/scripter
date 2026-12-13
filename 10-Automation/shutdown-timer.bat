@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0shutdown-timer.ps1" %*
pause
