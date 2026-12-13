@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-activation-check.ps1" %*
pause
