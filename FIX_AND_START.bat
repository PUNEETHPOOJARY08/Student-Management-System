@echo off
title Fix Issues and Start Backend
color 0A
echo.
echo ========================================
echo   FIXING ISSUES AND STARTING BACKEND
echo ========================================
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

REM Change to script directory
cd /d "%~dp0"

echo Step 1: Setting JAVA_HOME...
set JAVA_HOME=C:\Program Files\Java\jdk-24
echo JAVA_HOME = %JAVA_HOME%
echo.

echo Step 2: Checking Java...
java -version
if errorlevel 1 (
    echo.
    echo ERROR: Java not found!
    echo Please install Java first.
    pause
    exit /b 1
)
echo.

echo Step 3: Checking files...
if not exist "mvnw.cmd" (
    echo ERROR: mvnw.cmd not found!
    echo Make sure you're running this from the project folder.
    pause
    exit /b 1
)
echo OK: All files found
echo.

echo Step 4: Checking port 8080...
netstat -ano | findstr :8080 >nul
if not errorlevel 1 (
    echo WARNING: Port 8080 is in use!
    echo Trying to continue anyway...
    echo.
)
echo.

echo Step 5: Starting backend...
echo.
echo ========================================
echo   BACKEND IS STARTING...
echo   Please wait 1-2 minutes...
echo   DO NOT CLOSE THIS WINDOW!
echo ========================================
echo.

call mvnw.cmd spring-boot:run

if errorlevel 1 (
    echo.
    echo ========================================
    echo   ERROR: Backend failed to start!
    echo ========================================
    echo.
    echo Common causes:
    echo 1. MySQL not running - Start MySQL service
    echo 2. Wrong MySQL password - Check application.properties
    echo 3. Port 8080 in use - Close other applications
    echo.
    echo Check the error messages above for details.
    echo.
    pause
)

