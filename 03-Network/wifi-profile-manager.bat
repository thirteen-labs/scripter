@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0wifi-profile-manager.ps1" %*
pause
