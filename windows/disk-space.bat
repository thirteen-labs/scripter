@echo off
setlocal
set "SCRIPT=%~dp0disk-space.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
pause
