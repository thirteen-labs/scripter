@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0node-environment-check.ps1" %*
pause
