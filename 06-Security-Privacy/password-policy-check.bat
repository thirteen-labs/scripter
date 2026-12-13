@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0password-policy-check.ps1" %*
pause
