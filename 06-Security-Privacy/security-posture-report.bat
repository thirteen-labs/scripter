@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0security-posture-report.ps1" %*
pause
