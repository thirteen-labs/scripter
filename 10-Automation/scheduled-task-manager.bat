@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scheduled-task-manager.ps1" %*
pause
