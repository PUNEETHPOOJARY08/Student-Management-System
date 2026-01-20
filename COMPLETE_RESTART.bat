@echo off
title Complete Restart - Fix Network Error
color 0E
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   COMPLETE RESTART - FIXING NETWORK ERROR             ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

echo [1/5] Stopping all servers...
taskkill /F /IM java.exe 2>nul
taskkill /F /IM node.exe 2>nul
timeout /t 3 /nobreak >nul
echo Done.
echo.

echo [2/5] Setting up environment...
set JAVA_HOME=C:\Program Files\Java\jdk-24
cd /d "%~dp0"
echo Done.
echo.

echo [3/5] Starting Backend...
start "Backend Server" cmd /k "title Backend Server && color 0B && echo Starting Backend... && set JAVA_HOME=C:\Program Files\Java\jdk-24 && cd /d %~dp0 && call mvnw.cmd spring-boot:run"
echo Backend window opened. Waiting 60 seconds...
timeout /t 60 /nobreak >nul
echo.

echo [4/5] Testing Backend...
powershell -Command "try { $null = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 5; Write-Host '✅ Backend is running!' -ForegroundColor Green } catch { Write-Host '⏳ Backend still starting...' -ForegroundColor Yellow }"
echo.

echo [5/5] Starting Frontend...
cd frontend
start "Frontend Server" cmd /k "title Frontend Server && color 0C && echo Starting Frontend... && cd /d %~dp0 && npm start"
echo Frontend window opened.
echo.

echo ═══════════════════════════════════════════════════════
echo.
echo ✅ BOTH SERVERS STARTED!
echo.
echo Backend: http://localhost:8080
echo Frontend: http://localhost:3000 (will open automatically)
echo.
echo Wait 1-2 minutes for frontend to compile...
echo.
echo ═══════════════════════════════════════════════════════
echo.
pause

