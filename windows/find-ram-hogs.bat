@echo off
setlocal
set "SCRIPT=%~dp0find-ram-hogs.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
pause
