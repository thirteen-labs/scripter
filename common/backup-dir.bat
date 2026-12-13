@echo off
setlocal
set "SCRIPT=%~dp0backup-dir.sh"
set /p SRC=Source dir: 
set /p DST=Dest dir (blank for .): 
if "%DST%"=="" set "DST=."
bash "%SCRIPT%" "%SRC%" "%DST%"
pause
