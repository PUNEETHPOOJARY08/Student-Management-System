@echo off
title Start Everything - Network Error Fixed
color 0A
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   STARTING EVERYTHING - NETWORK ERROR FIXED           ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

REM Stop everything first
echo [1/4] Stopping existing servers...
taskkill /F /IM java.exe 2>nul
taskkill /F /IM node.exe 2>nul
timeout /t 3 /nobreak >nul
echo Done.
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24
cd /d "%~dp0"

echo [2/4] Starting Backend Server...
start "Backend - KEEP OPEN" cmd /k "title Backend Server && color 0B && echo ╔═══════════════════════════════════════════════════════╗ && echo ║   BACKEND SERVER - DO NOT CLOSE!                        ║ && echo ╚═══════════════════════════════════════════════════════╝ && echo. && echo Starting... && echo Wait for: Started StudentManagementSystemApplication && echo. && set JAVA_HOME=C:\Program Files\Java\jdk-24 && cd /d %~dp0 && call mvnw.cmd spring-boot:run"

echo Backend starting... Waiting 60 seconds...
timeout /t 60 /nobreak >nul

echo.
echo [3/4] Testing Backend...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 5; Write-Host '✅ Backend is running!' -ForegroundColor Green } catch { Write-Host '⏳ Still starting...' -ForegroundColor Yellow }"
echo.

echo [4/4] Starting Frontend...
cd frontend
start "Frontend - KEEP OPEN" cmd /k "title Frontend Server && color 0C && echo ╔═══════════════════════════════════════════════════════╗ && echo ║   FRONTEND SERVER - DO NOT CLOSE!                       ║ && echo ╚═══════════════════════════════════════════════════════╝ && echo. && echo Starting... && echo Browser will open automatically && echo. && cd /d %~dp0 && npm start"

echo.
echo ═══════════════════════════════════════════════════════
echo.
echo ✅ BOTH SERVERS STARTED!
echo.
echo Backend: http://localhost:8080
echo Frontend: http://localhost:3000
echo.
echo IMPORTANT:
echo - Keep both windows OPEN
echo - Wait 1-2 minutes for frontend to compile
echo - Browser will open automatically
echo.
echo ═══════════════════════════════════════════════════════
echo.
pause

