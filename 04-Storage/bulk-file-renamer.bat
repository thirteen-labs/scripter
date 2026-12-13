@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0bulk-file-renamer.ps1" %*
pause
