@echo off
setlocal
set "SCRIPT=%~dp0count-loc.sh"
set /p P=Path (blank for .): 
if "%P%"=="" set "P=."
bash "%SCRIPT%" "%P%"
pause
