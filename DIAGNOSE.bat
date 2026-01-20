@echo off
title Diagnosing Backend Issues
color 0E
echo.
echo ========================================
echo   DIAGNOSING BACKEND ISSUES
echo ========================================
echo.

echo [1] Checking Java...
java -version
if errorlevel 1 (
    echo ERROR: Java not found!
    echo Please install Java 17 or higher
    pause
    exit /b 1
) else (
    echo OK: Java is installed
)
echo.

echo [2] Checking JAVA_HOME...
if "%JAVA_HOME%"=="" (
    echo WARNING: JAVA_HOME not set
    echo Setting JAVA_HOME to: C:\Program Files\Java\jdk-24
    set JAVA_HOME=C:\Program Files\Java\jdk-24
) else (
    echo OK: JAVA_HOME is set to %JAVA_HOME%
)
echo.

echo [3] Checking if mvnw.cmd exists...
if exist "mvnw.cmd" (
    echo OK: mvnw.cmd found
) else (
    echo ERROR: mvnw.cmd not found!
    echo Make sure you're in the project root folder
    pause
    exit /b 1
)
echo.

echo [4] Checking application.properties...
if exist "src\main\resources\application.properties" (
    echo OK: application.properties found
    echo.
    echo Current database settings:
    findstr "password" src\main\resources\application.properties
) else (
    echo ERROR: application.properties not found!
)
echo.

echo [5] Checking if port 8080 is available...
netstat -ano | findstr :8080
if errorlevel 1 (
    echo OK: Port 8080 is available
) else (
    echo WARNING: Port 8080 is already in use!
    echo You may need to close other applications
)
echo.

echo [6] Checking MySQL service...
sc query MySQL80 2>nul | findstr "RUNNING"
if errorlevel 1 (
    echo WARNING: MySQL service may not be running
    echo Please start MySQL service
) else (
    echo OK: MySQL service appears to be running
)
echo.

echo ========================================
echo   DIAGNOSIS COMPLETE
echo ========================================
echo.
echo If you see any ERRORS above, fix them first.
echo Then try running START_BACKEND.bat again.
echo.
pause

