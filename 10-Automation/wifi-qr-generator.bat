@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0wifi-qr-generator.ps1" %*
pause
