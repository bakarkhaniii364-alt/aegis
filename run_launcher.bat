@echo off
setlocal enabledelayedexpansion

:: Get the directory of the batch script
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

echo ==============================================
echo  aegis Launcher Setup
echo ==============================================

:: Check for Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js and NPM are required to run this software.
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

:: Check for global Electron
where electron >nul 2>nul
if %errorlevel% neq 0 (
    echo [INFO] Global Electron not found. Installing globally...
    call npm install -g electron@42.0.1
    where electron >nul 2>nul
    if !errorlevel! neq 0 (
        echo [ERROR] Failed to install/find global Electron.
        echo Please run: npm install -g electron@42.0.1
        pause
        exit /b 1
    )
)

echo [SUCCESS] Configuration checked successfully.
echo [INFO] Starting aegis Engine...

:: Launch Electron in background using the global installation
start "" electron .

echo [INFO] aegis launched. Use Ctrl+Shift+Space to toggle the Command Bar.
timeout /t 3 >nul
