@echo off
echo ========================================
echo Testing Backend Connection
echo ========================================
echo.

echo Testing if backend is running on http://localhost:8080...
echo.

curl -s http://localhost:8080/api/students >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ SUCCESS: Backend is running!
    echo.
    echo Testing API endpoint...
    curl http://localhost:8080/api/students
    echo.
    echo.
) else (
    echo ❌ ERROR: Backend is NOT running!
    echo.
    echo Please start the backend first:
    echo 1. Run RUN.bat
    echo 2. Or use: mvnw.cmd spring-boot:run
    echo 3. Wait for "Started StudentManagementSystemApplication"
    echo.
)

pause

