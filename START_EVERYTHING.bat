@echo off
title Starting Student Management System - ALL IN ONE
color 0A
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   STUDENT MANAGEMENT SYSTEM - STARTING EVERYTHING!     ║
╚═══════════════════════════════════════════════════════════╝
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

REM Change to project directory
cd /d "%~dp0"

echo [1/3] Starting Backend Server...
echo.
start "Backend - DO NOT CLOSE!" cmd /k "title Backend Server && color 0B && echo Starting Backend... && set JAVA_HOME=C:\Program Files\Java\jdk-24 && cd /d %~dp0 && call mvnw.cmd spring-boot:run"

echo Backend window opened. Waiting 45 seconds for it to start...
echo.
timeout /t 45 /nobreak >nul

echo.
echo [2/3] Testing Backend...
powershell -Command "try { $null = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 3; Write-Host '✅ Backend is running!' } catch { Write-Host '⏳ Backend still starting...' }"

echo.
echo [3/3] Starting Frontend...
echo.
start "Frontend - DO NOT CLOSE!" cmd /k "title Frontend Server && color 0C && echo Starting Frontend... && cd /d %~dp0frontend && npm start"

echo.
echo ═══════════════════════════════════════════════════════
echo.
echo ✅ BOTH SERVERS ARE STARTING!
echo.
echo Backend: http://localhost:8080
echo Frontend: http://localhost:3000 (will open automatically)
echo.
echo TWO WINDOWS OPENED:
echo 1. Backend window - Keep it open!
echo 2. Frontend window - Keep it open!
echo.
echo Wait 1-2 minutes, then browser will open automatically!
echo.
echo ═══════════════════════════════════════════════════════
echo.
pause

