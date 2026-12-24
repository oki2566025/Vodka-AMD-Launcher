@echo off
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0\larp\Launch-LARP-GTX-1060.ps1" %*
if errorlevel 1 (
    echo.
    echo [LARP exited with error code %errorlevel%]
    pause
)