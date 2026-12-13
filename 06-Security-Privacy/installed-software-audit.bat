@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0installed-software-audit.ps1" %*
pause
