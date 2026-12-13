@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0software-inventory.ps1" %*
pause
