@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0environment-path-auditor.ps1" %*
pause
