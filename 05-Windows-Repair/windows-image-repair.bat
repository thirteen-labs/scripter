@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-image-repair.ps1" %*
pause
