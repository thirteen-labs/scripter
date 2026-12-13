@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0one-click-pc-diagnostic.ps1" %*
pause
