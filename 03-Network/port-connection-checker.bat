@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0port-connection-checker.ps1" %*
pause
