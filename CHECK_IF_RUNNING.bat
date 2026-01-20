@echo off
title Check if Backend is Running
color 0B
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║        CHECKING IF BACKEND IS RUNNING                  ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

echo Testing connection to http://localhost:8080/api/students...
echo.

powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 5; Write-Host ''; Write-Host '✅ SUCCESS: Backend IS running!'; Write-Host ''; Write-Host 'Response:' $response.Content; Write-Host ''; Write-Host 'You can now start the frontend!' } catch { Write-Host ''; Write-Host '❌ Backend is NOT running or not ready yet.'; Write-Host ''; Write-Host 'Possible reasons:'; Write-Host '1. Backend is still starting (wait 1-2 minutes)'; Write-Host '2. Backend failed to start (check for errors)'; Write-Host '3. MySQL connection issue'; Write-Host ''; Write-Host 'Try: Double-click START_NOW_SIMPLE.bat to start backend' }"

echo.
echo ═══════════════════════════════════════════════════════
echo.
pause

