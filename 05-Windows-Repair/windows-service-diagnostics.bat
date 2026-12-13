@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows-service-diagnostics.ps1" %*
pause
