@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0developer-cache-cleaner.ps1" %*
pause
