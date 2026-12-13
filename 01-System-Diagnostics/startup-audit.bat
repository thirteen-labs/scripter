@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0startup-audit.ps1" %*
pause
