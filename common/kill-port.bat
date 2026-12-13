@echo off
setlocal
set "SCRIPT=%~dp0kill-port.sh"
set /p PORT=Port: 
bash "%SCRIPT%" "%PORT%"
pause
