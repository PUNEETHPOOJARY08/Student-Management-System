@echo off
title Student Management System - RUNNING NOW
color 0A
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   STUDENT MANAGEMENT SYSTEM - STARTING NOW!             ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo Setting up environment...
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24
set PATH=%JAVA_HOME%\bin;%PATH%

REM Change to project directory
cd /d "%~dp0"

echo [✓] Java configured
echo [✓] Directory set
echo.
echo Starting backend server...
echo This will take 1-2 minutes. Please wait...
echo.
echo ═══════════════════════════════════════════════════════
echo.

REM Start backend
start "Backend Server" cmd /k "set JAVA_HOME=C:\Program Files\Java\jdk-24 && cd /d %~dp0 && call mvnw.cmd spring-boot:run"

echo Backend is starting in a new window...
echo.
echo Waiting 30 seconds for backend to start...
timeout /t 30 /nobreak >nul

echo.
echo Testing if backend is ready...
echo.

powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 5; Write-Host '✅ BACKEND IS RUNNING!' } catch { Write-Host '⏳ Backend is still starting... Please wait 1 more minute and check the backend window.' }"

echo.
echo ═══════════════════════════════════════════════════════
echo.
echo NEXT STEP: Start Frontend
echo.
echo 1. A new window opened for the backend - KEEP IT OPEN!
echo 2. Wait for "Started StudentManagementSystemApplication" in that window
echo 3. Then open a NEW PowerShell window
echo 4. Run: cd frontend
echo 5. Run: npm start
echo.
echo Or I can start the frontend for you now...
echo.
set /p startFrontend="Start frontend now? (Y/N): "

if /i "%startFrontend%"=="Y" (
    echo.
    echo Starting frontend...
    start "Frontend Server" cmd /k "cd /d %~dp0frontend && npm start"
    echo.
    echo ✅ Both backend and frontend are starting!
    echo.
    echo Backend: http://localhost:8080
    echo Frontend: http://localhost:3000 (will open automatically)
    echo.
) else (
    echo.
    echo To start frontend manually:
    echo 1. Open new PowerShell
    echo 2. cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem\frontend
    echo 3. npm start
    echo.
)

echo.
echo ═══════════════════════════════════════════════════════
echo.
echo IMPORTANT: Keep both windows open!
echo.
pause

