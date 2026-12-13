@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0running-processes.ps1" %*
pause
