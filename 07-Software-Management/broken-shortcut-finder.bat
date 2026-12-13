@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0broken-shortcut-finder.ps1" %*
pause
