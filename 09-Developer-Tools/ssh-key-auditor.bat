@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0ssh-key-auditor.ps1" %*
pause
