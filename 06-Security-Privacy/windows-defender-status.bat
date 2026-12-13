@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-defender-status.ps1" %*
pause
