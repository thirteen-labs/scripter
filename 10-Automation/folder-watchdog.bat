@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0folder-watchdog.ps1" %*
pause
