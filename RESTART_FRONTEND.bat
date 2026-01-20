@echo off
title Restart Frontend
color 0C
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   RESTARTING FRONTEND                                  ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

cd /d "%~dp0frontend"

echo Stopping any existing frontend...
taskkill /F /IM node.exe 2>nul
timeout /t 2 /nobreak >nul

echo.
echo Starting frontend...
echo.

start "Frontend Server" cmd /k "title Frontend Server && color 0C && echo Starting Frontend... && cd /d %~dp0 && npm start"

echo.
echo Frontend is starting...
echo Browser will open automatically at http://localhost:3000
echo.
echo Wait 1-2 minutes...
echo.
pause

