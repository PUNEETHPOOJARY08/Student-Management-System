@echo off
title Student Management System - Backend Server
color 0A
echo.
echo ========================================
echo   STUDENT MANAGEMENT SYSTEM - BACKEND
echo ========================================
echo.
echo Starting backend server...
echo Please wait, this may take 1-2 minutes...
echo.
echo DO NOT CLOSE THIS WINDOW!
echo.
echo ========================================
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

REM Check if Java exists
if not exist "%JAVA_HOME%\bin\java.exe" (
    echo ERROR: Java not found at %JAVA_HOME%
    echo.
    echo Please check your Java installation.
    pause
    exit /b 1
)

echo Java found at: %JAVA_HOME%
echo.

REM Change to project directory
cd /d "%~dp0"

echo Current directory: %CD%
echo.

REM Run Maven Wrapper
echo Starting Spring Boot application...
echo.
call mvnw.cmd spring-boot:run

REM If we get here, something went wrong
if errorlevel 1 (
    echo.
    echo ========================================
    echo ERROR: Backend failed to start!
    echo ========================================
    echo.
    echo Common issues:
    echo 1. Database connection failed - Check MySQL password in application.properties
    echo 2. Port 8080 already in use - Close other applications
    echo 3. MySQL not running - Start MySQL service
    echo.
    pause
)
