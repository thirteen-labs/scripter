@echo off
setlocal
set "SCRIPT=%~dp0flush-network.ps1"
powershell -NoProfile -Command "Start-Process powershell -ArgumentList '-ExecutionPolicy Bypass -NoProfile -File \"%SCRIPT%\"' -Verb RunAs"
pause
