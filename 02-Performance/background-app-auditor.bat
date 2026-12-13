@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0background-app-auditor.ps1" %*
pause
