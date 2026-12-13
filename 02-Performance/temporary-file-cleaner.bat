@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0temporary-file-cleaner.ps1" %*
pause
