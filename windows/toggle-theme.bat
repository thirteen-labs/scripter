@echo off
setlocal
set "SCRIPT=%~dp0toggle-theme.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
pause
