@echo off
title Starting Backend - Check for Errors
color 0E
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   STARTING BACKEND - ERROR LOGGING ENABLED            ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo This will save all output to: backend_log.txt
echo.
echo Starting in 3 seconds...
timeout /t 3 /nobreak >nul
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

REM Change to script directory
cd /d "%~dp0"

echo [INFO] Java Home: %JAVA_HOME%
echo [INFO] Current Directory: %CD%
echo.
echo [INFO] Starting Spring Boot application...
echo [INFO] All output will be saved to backend_log.txt
echo.
echo ═══════════════════════════════════════════════════════
echo.

REM Run Maven Wrapper and save output to log file
call mvnw.cmd spring-boot:run > backend_log.txt 2>&1

REM If we get here, something went wrong
echo.
echo ═══════════════════════════════════════════════════════
echo.
echo Backend has stopped or encountered an error.
echo.
echo Check the file: backend_log.txt
echo It contains all error messages.
echo.
echo Opening the log file now...
echo.
notepad backend_log.txt

pause

