@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0disk-cleanup-assistant.ps1" %*
pause
