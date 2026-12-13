@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0network-adapter-reset.ps1" %*
pause
