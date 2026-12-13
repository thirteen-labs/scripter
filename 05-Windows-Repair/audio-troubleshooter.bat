@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0audio-troubleshooter.ps1" %*
pause
