@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0dns-cache-flusher.ps1" %*
pause
