@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0file-integrity-checker.ps1" %*
pause
