@echo off
title Starting Backend - DO NOT CLOSE!
color 0A
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   STARTING STUDENT MANAGEMENT SYSTEM BACKEND         ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo IMPORTANT: DO NOT CLOSE THIS WINDOW!
echo.
echo This will take 1-2 minutes on first run...
echo Please wait...
echo.
echo ═══════════════════════════════════════════════════════
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

REM Change to script directory
cd /d "%~dp0"

echo [INFO] Java Home: %JAVA_HOME%
echo [INFO] Current Directory: %CD%
echo.
echo [INFO] Starting Spring Boot application...
echo.
echo ═══════════════════════════════════════════════════════
echo.

REM Run Maven Wrapper
call mvnw.cmd spring-boot:run

echo.
echo ═══════════════════════════════════════════════════════
echo.
echo Backend has stopped.
echo.
pause

