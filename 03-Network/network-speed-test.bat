@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0network-speed-test.ps1" %*
pause
