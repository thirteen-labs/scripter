@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0winget-software-installer.ps1" %*
pause
