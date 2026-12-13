@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0system-file-repair.ps1" %*
pause
