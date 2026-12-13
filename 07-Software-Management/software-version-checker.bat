@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0software-version-checker.ps1" %*
pause
