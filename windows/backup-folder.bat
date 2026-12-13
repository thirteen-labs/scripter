@echo off
setlocal
set "SCRIPT=%~dp0backup-folder.ps1"
set /p SRC=Source folder: 
set /p DST=Dest folder (blank for Desktop): 
if "%DST%"=="" set "DST=%USERPROFILE%\Desktop"
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -Source "%SRC%" -Dest "%DST%"
pause
