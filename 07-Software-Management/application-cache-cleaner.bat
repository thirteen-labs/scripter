@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0application-cache-cleaner.ps1" %*
pause
