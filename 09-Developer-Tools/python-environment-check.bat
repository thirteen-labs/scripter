@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0python-environment-check.ps1" %*
pause
