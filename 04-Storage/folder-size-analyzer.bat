@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0folder-size-analyzer.ps1" %*
pause
