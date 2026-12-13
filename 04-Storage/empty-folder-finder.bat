@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0empty-folder-finder.ps1" %*
pause
