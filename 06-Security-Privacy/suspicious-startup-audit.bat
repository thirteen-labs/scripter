@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0suspicious-startup-audit.ps1" %*
pause
