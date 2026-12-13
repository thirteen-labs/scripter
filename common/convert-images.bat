@echo off
setlocal
set "SCRIPT=%~dp0convert-images.sh"
set /p DIR=Folder (blank for .): 
set /p FMT=Format (blank for png): 
if "%DIR%"=="" set "DIR=."
if "%FMT%"=="" set "FMT=png"
bash "%SCRIPT%" "%DIR%" "%FMT%"
pause
