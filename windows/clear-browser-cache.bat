@echo off
setlocal
set "SCRIPT=%~dp0clear-browser-cache.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
pause
