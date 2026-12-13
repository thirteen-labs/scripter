@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0recycle-bin-manager.ps1" %*
pause
