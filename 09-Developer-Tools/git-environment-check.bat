@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0git-environment-check.ps1" %*
pause
