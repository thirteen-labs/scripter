@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0driver-audit.ps1" %*
pause
