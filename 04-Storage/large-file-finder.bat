@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0large-file-finder.ps1" %*
pause
