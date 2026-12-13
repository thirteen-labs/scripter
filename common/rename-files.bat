@echo off
setlocal
set "SCRIPT=%~dp0rename-files.sh"
set /p DIR=Folder (blank for .): 
if "%DIR%"=="" set "DIR=."
bash "%SCRIPT%" "%DIR%"
pause
