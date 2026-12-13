@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0hardware-diagnostics.ps1" %*
pause
