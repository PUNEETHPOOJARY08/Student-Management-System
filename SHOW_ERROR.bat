@echo off
title Show Last Error
color 0C
cls
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║              LAST ERROR MESSAGES                      ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

if exist backend_log.txt (
    echo Reading from backend_log.txt...
    echo.
    echo ═══════════════════════════════════════════════════════
    echo.
    type backend_log.txt | findstr /i /c:"error" /c:"exception" /c:"failed" /c:"cannot" /c:"unable"
    echo.
    echo ═══════════════════════════════════════════════════════
    echo.
    echo Full log saved in: backend_log.txt
    echo.
    echo Do you want to see the full log? (Y/N)
    set /p choice=
    if /i "%choice%"=="Y" (
        notepad backend_log.txt
    )
) else (
    echo No log file found.
    echo.
    echo Please run START_WITH_ERROR_LOG.bat first to capture errors.
    echo.
)

pause

