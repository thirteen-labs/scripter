@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0disk-space-analyzer.ps1" %*
pause
