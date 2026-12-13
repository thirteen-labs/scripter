@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0duplicate-file-finder.ps1" %*
pause
