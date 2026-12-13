@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0folder-synchronizer.ps1" %*
pause
