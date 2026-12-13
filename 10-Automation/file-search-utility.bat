@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0file-search-utility.ps1" %*
pause
