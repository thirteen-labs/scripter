@echo off
setlocal
set "SCRIPT=%~dp0ping-check.sh"
set /p HOST=Host (blank for 8.8.8.8): 
if "%HOST%"=="" set "HOST=8.8.8.8"
bash "%SCRIPT%" "%HOST%"
pause
