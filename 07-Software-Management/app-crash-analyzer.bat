@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0app-crash-analyzer.ps1" %*
pause
