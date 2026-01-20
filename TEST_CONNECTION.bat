@echo off
title Test Backend Connection
color 0B
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   TESTING BACKEND CONNECTION                            ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

echo Testing http://localhost:8080/api/students...
echo.

powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080/api/students' -UseBasicParsing -TimeoutSec 5; Write-Host '✅ SUCCESS: Backend is accessible!' -ForegroundColor Green; Write-Host ''; Write-Host 'Status Code:' $response.StatusCode; Write-Host 'Response:' $response.Content; Write-Host ''; Write-Host 'Backend is working correctly!' -ForegroundColor Green } catch { Write-Host '❌ ERROR: Backend not accessible' -ForegroundColor Red; Write-Host ''; Write-Host 'Error:' $_.Exception.Message; Write-Host ''; Write-Host 'Possible causes:'; Write-Host '1. Backend not running'; Write-Host '2. Port 8080 blocked'; Write-Host '3. Firewall blocking connection' }"

echo.
echo ═══════════════════════════════════════════════════════
echo.
pause

