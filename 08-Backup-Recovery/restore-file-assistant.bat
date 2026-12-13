@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0restore-file-assistant.ps1" %*
pause
