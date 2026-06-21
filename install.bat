@echo off
title DiscordLyrics Installer
color 0B

echo.
echo  ============================================
echo     DiscordLyrics Installer v1.5.0
echo     Spotify Lyrics for Discord
echo  ============================================
echo.

:: Check for Git
echo [1/6] Checking for Git...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed!
    echo Please install Git from: https://git-scm.com/downloads
    echo.
    pause
    exit /b 1
)
echo       Git found.

:: Check for Node.js
echo [2/6] Checking for Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed!
    echo Please install Node.js v18+ from: https://nodejs.org/
    echo.
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('node --version') do set NODE_VER=%%i
echo       Node.js %NODE_VER% found.

:: Check for pnpm
echo [3/6] Checking for pnpm...
pnpm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo       pnpm not found, installing...
    npm install -g pnpm
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to install pnpm!
        echo.
        pause
        exit /b 1
    )
)
for /f "tokens=*" %%i in ('pnpm --version') do set PNPM_VER=%%i
echo       pnpm %PNPM_VER% found.

:: Clone Vencord
echo [4/6] Cloning Vencord...
set BUILD_DIR=%TEMP%\DiscordLyricsBuild
if exist "%BUILD_DIR%" (
    echo       Removing previous build directory...
    rmdir /s /q "%BUILD_DIR%"
)
git clone https://github.com/Vendicated/Vencord.git "%BUILD_DIR%"
if %errorlevel% neq 0 (
    echo [ERROR] Failed to clone Vencord!
    echo.
    pause
    exit /b 1
)
echo       Vencord cloned.

:: Copy plugin into userplugins
echo [5/6] Installing DiscordLyrics plugin...
mkdir "%BUILD_DIR%\src\userplugins\spotifyLyricsStatus" 2>nul
copy /y "%~dp0index.ts" "%BUILD_DIR%\src\userplugins\spotifyLyricsStatus\index.ts" >nul
copy /y "%~dp0native.ts" "%BUILD_DIR%\src\userplugins\spotifyLyricsStatus\native.ts" >nul
if %errorlevel% neq 0 (
    echo [ERROR] Failed to copy plugin files!
    echo.
    pause
    exit /b 1
)
echo       Plugin files installed.

:: Build and inject
echo [6/6] Building and injecting Vencord...
cd /d "%BUILD_DIR%"
call pnpm install
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install dependencies!
    echo.
    pause
    exit /b 1
)
call pnpm build
if %errorlevel% neq 0 (
    echo [ERROR] Build failed!
    echo.
    pause
    exit /b 1
)
call pnpm inject
if %errorlevel% neq 0 (
    echo [ERROR] Injection failed! Make sure Discord is closed.
    echo.
    pause
    exit /b 1
)

echo.
echo  ============================================
echo     DiscordLyrics installed successfully!
echo     Discord will now restart.
echo  ============================================
echo.

:: Cleanup
rmdir /s /q "%BUILD_DIR%" 2>nul

timeout /t 3 >nul
exit /b 0
