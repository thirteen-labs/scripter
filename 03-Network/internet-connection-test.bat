@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0internet-connection-test.ps1" %*
pause
