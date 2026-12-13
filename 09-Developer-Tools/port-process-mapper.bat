@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0port-process-mapper.ps1" %*
pause
