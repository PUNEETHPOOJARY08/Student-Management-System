@echo off
echo ========================================
echo   Student Management System - Backend
echo ========================================
echo.

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

echo Java Home: %JAVA_HOME%
echo.
echo Starting Spring Boot application...
echo This may take a minute on first run...
echo.

REM Run Maven Wrapper
call mvnw.cmd spring-boot:run

pause

