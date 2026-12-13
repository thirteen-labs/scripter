@echo off
setlocal
set "SCRIPT=%~dp0find-large-files.sh"
set /p P=Path (blank for .): 
set /p S=Size MB (blank for 100): 
if "%P%"=="" set "P=."
if "%S%"=="" set "S=100"
bash "%SCRIPT%" "%P%" "%S%"
pause
