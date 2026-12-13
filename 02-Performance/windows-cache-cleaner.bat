@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-cache-cleaner.ps1" %*
pause
