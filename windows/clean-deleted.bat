@echo off
setlocal
set "SCRIPT=%~dp0clean-deleted.ps1"
powershell -NoProfile -Command "Start-Process powershell -ArgumentList '-ExecutionPolicy Bypass -NoProfile -File \"%SCRIPT%\"' -Verb RunAs"
