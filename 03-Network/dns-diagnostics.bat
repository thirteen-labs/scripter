@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0dns-diagnostics.ps1" %*
pause
