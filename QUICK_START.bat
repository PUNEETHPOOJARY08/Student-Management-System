@echo off
title Quick Start - Student Management System
color 0A
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   QUICK START - STUDENT MANAGEMENT SYSTEM              ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

echo Checking current status...
echo.

powershell -Command "try { $null = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 3; Write-Host '✅ Backend: RUNNING' -ForegroundColor Green } catch { Write-Host '❌ Backend: NOT RUNNING' -ForegroundColor Red }"

$nodeCount = powershell -Command "(Get-Process -Name node -ErrorAction SilentlyContinue | Measure-Object).Count"
if %nodeCount% GTR 0 (
    echo ✅ Frontend: RUNNING
) else (
    echo ❌ Frontend: NOT RUNNING
)

echo.
echo ═══════════════════════════════════════════════════════
echo.

if %nodeCount% GTR 0 (
    echo Both servers appear to be running!
    echo.
    echo Open browser: http://localhost:3000
    echo.
    pause
    exit /b 0
)

echo Starting everything...
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24
cd /d "%~dp0"

echo [1/2] Starting Backend...
start "Backend" cmd /k "title Backend && color 0B && echo Backend starting... && set JAVA_HOME=C:\Program Files\Java\jdk-24 && cd /d %~dp0 && call mvnw.cmd spring-boot:run"

echo Waiting 60 seconds for backend...
timeout /t 60 /nobreak >nul

echo.
echo [2/2] Starting Frontend...
cd frontend
start "Frontend" cmd /k "title Frontend && color 0C && echo Frontend starting... && cd /d %~dp0 && npm start"

echo.
echo ═══════════════════════════════════════════════════════
echo.
echo ✅ Both servers are starting!
echo.
echo Backend: http://localhost:8080
echo Frontend: http://localhost:3000 (opens automatically)
echo.
echo Wait 1-2 minutes, then browser opens!
echo.
echo Keep both windows OPEN!
echo.
pause

