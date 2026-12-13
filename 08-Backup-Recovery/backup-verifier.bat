@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0backup-verifier.ps1" %*
pause
