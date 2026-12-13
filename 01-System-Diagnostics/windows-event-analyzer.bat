@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-event-analyzer.ps1" %*
pause
