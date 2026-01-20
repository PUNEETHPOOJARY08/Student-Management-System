@echo off
title Verify Backend is Running
color 0A
echo.
echo ========================================
echo   VERIFYING BACKEND STATUS
echo ========================================
echo.

echo Checking if backend is running on port 8080...
echo.

netstat -ano | findstr :8080 >nul
if errorlevel 1 (
    echo ❌ Backend is NOT running on port 8080
    echo.
    echo Please start the backend:
    echo 1. Double-click FIX_AND_START.bat
    echo 2. Wait for "Started StudentManagementSystemApplication"
    echo.
) else (
    echo ✅ Port 8080 is in use - Backend might be running!
    echo.
    echo Testing API endpoint...
    echo.
    
    powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 5; Write-Host '✅ SUCCESS: Backend is running!'; Write-Host 'Response:' $response.Content } catch { Write-Host '❌ ERROR: Backend not responding'; Write-Host $_.Exception.Message }"
)

echo.
echo ========================================
echo.
pause

