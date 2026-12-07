@echo off
title ChatLock uninstaller
net session >nul 2>&1
if %errorlevel% equ 0 goto run
set "CHATLOCK_SELF=%~f0"
powershell -NoProfile -Command "Start-Process -FilePath $env:CHATLOCK_SELF -Verb RunAs"
exit /b

:run
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\uninstall.ps1"
echo.
pause
