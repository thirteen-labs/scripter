@echo off
setlocal
set "SCRIPT=%~dp0show-info.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
pause
