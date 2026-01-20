@echo off
title Check MySQL Password
color 0B
echo.
echo ========================================
echo   CHECKING MYSQL PASSWORD
echo ========================================
echo.
echo This will test if your MySQL password is "root"
echo.

echo Testing connection with password "root"...
echo.

mysql -u root -proot -e "SELECT 1;" 2>nul
if errorlevel 1 (
    echo.
    echo ❌ FAILED: Password is NOT "root"
    echo.
    echo Your MySQL password is different!
    echo.
    echo You need to:
    echo 1. Find your actual MySQL password
    echo 2. Update application.properties with correct password
    echo.
    echo To find your password:
    echo - Check if you wrote it down somewhere
    echo - Or try to connect to MySQL with MySQL Workbench
    echo - Or reset MySQL password
    echo.
) else (
    echo.
    echo ✅ SUCCESS: Password IS "root"
    echo.
    echo Your MySQL password is correct!
    echo The problem might be something else.
    echo Try running DIAGNOSE.bat to find other issues.
    echo.
)

echo.
pause

