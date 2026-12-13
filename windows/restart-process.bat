@echo off
setlocal
set "SCRIPT=%~dp0restart-process.ps1"
set /p NAME=Process name: 
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -Name "%NAME%"
pause
