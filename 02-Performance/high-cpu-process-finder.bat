@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0high-cpu-process-finder.ps1" %*
pause
