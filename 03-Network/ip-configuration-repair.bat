@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0ip-configuration-repair.ps1" %*
pause
