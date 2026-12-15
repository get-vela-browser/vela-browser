@echo off
setlocal enabledelayedexpansion
title Vela Browser - Windows Installer Builder

echo.
echo   ==========================================
echo     Vela Browser v1.0.0 - Windows Builder
echo   ==========================================
echo.

where node >nul 2>&1
if errorlevel 1 (
    echo [!] Node.js is required to build the Windows installer.
    echo     Install Node.js 20+ LTS from https://nodejs.org and re-run this script.
    pause
    exit /b 1
)

if exist "vela-browser\package.json" (
    cd vela-browser
) else if not exist "package.json" (
    echo [!] Could not find package.json.
    echo     Extract vela-windows-source-1.0.0.zip and run this script from the extracted folder.
    pause
    exit /b 1
)

echo [1/3] Installing dependencies...
call npm install
if errorlevel 1 (
    echo [!] npm install failed. Check your internet connection and try again.
    pause
    exit /b 1
)

echo.
echo [2/3] Running syntax check and unit tests...
call npm run check && call npm test
if errorlevel 1 (
    echo [!] Checks failed. Aborting installer build.
    pause
    exit /b 1
)

echo.
echo [3/3] Building Windows NSIS installer (.exe) and Portable executable...
call npm run dist:win
if errorlevel 1 (
    echo [!] Build failed. See errors above.
    pause
    exit /b 1
)

echo.
echo   [OK] Done! Your Windows installers are in:
echo        %CD%\dist-app\
echo.
if exist "dist-app" start "" "dist-app"
pause
