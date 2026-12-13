@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0file-extension-analyzer.ps1" %*
pause
