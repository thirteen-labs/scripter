@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0local-account-audit.ps1" %*
pause
