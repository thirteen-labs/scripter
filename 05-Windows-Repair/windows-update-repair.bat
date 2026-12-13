@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-update-repair.ps1" %*
pause
