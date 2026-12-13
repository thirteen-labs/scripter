@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0memory-usage-analyzer.ps1" %*
pause
