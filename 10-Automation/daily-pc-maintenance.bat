@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0daily-pc-maintenance.ps1" %*
pause
