@echo off
title ChatLock installer
net session >nul 2>&1
if %errorlevel% equ 0 goto run
set "CHATLOCK_SELF=%~f0"
powershell -NoProfile -Command "Start-Process -FilePath $env:CHATLOCK_SELF -Verb RunAs"
exit /b

:run
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\install.ps1"
echo.
pause
