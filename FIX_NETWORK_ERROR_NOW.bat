@echo off
title Fix Network Error - Starting Backend Properly
color 0C
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   FIXING NETWORK ERROR - STARTING BACKEND PROPERLY    ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

REM Stop any existing Java processes
echo [1/4] Stopping any existing backend processes...
taskkill /F /IM java.exe 2>nul
timeout /t 2 /nobreak >nul
echo Done.
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24
set PATH=%JAVA_HOME%\bin;%PATH%

REM Change to project directory
cd /d "%~dp0"

echo [2/4] Environment configured
echo Java: %JAVA_HOME%
echo Directory: %CD%
echo.

echo [3/4] Starting backend server...
echo This will take 1-2 minutes. Please wait...
echo.
echo IMPORTANT: A new window will open for the backend.
echo Keep that window open!
echo.

REM Start backend in new window
start "Backend Server - KEEP OPEN" cmd /k "title Backend Server && color 0B && echo. && echo ╔═══════════════════════════════════════════════════════╗ && echo ║   BACKEND SERVER - DO NOT CLOSE THIS WINDOW!            ║ && echo ╚═══════════════════════════════════════════════════════╝ && echo. && echo Starting backend... && echo Please wait 1-2 minutes... && echo. && set JAVA_HOME=C:\Program Files\Java\jdk-24 && cd /d %~dp0 && call mvnw.cmd spring-boot:run"

echo Backend window opened!
echo.
echo [4/4] Waiting 60 seconds for backend to start...
echo.

REM Wait and test
timeout /t 60 /nobreak >nul

echo.
echo Testing backend connection...
echo.

powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 5; Write-Host ''; Write-Host '✅ SUCCESS: Backend is running!' -ForegroundColor Green; Write-Host 'Response: ' $response.StatusCode; Write-Host ''; Write-Host 'You can now start the frontend!' -ForegroundColor Green } catch { Write-Host ''; Write-Host '⏳ Backend is still starting...' -ForegroundColor Yellow; Write-Host 'Please wait 1 more minute and check the backend window.'; Write-Host 'Look for: Started StudentManagementSystemApplication' }"

echo.
echo ═══════════════════════════════════════════════════════
echo.
echo NEXT STEPS:
echo.
echo 1. Check the backend window
echo    Look for: "Started StudentManagementSystemApplication"
echo.
echo 2. Test in browser:
echo    Go to: http://localhost:8080/api/students
echo    Should see: [] (empty brackets)
echo.
echo 3. Start frontend:
echo    Open new PowerShell
echo    cd frontend
echo    npm start
echo.
echo ═══════════════════════════════════════════════════════
echo.
pause

