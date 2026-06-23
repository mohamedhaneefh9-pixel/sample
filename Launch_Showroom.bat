@echo off
title LUXORA FURNITURE - SHOWROOM LAUNCHER
echo ==========================================================
echo    LUXORA FURNITURE - VIRTUAL 3D SHOWROOM LAUNCHER
echo ==========================================================
echo.

:: 1. Start the backend API server in a new console window
echo [1/3] Starting Resilient Backend API Server...
start "LUXORA API Server" cmd /c "cd server && node server.js"

:: 2. Start the frontend Next.js server in another console window
echo [2/3] Starting Next.js Showroom Client...
start "LUXORA Showroom Client" cmd /c "cd client && npm run dev"

:: 3. Give Next.js a few seconds to spin up and bind port 3000
echo [3/3] Initializing 3D Canvas assets (please wait 6 seconds)...
timeout /t 6 /nobreak >nul

:: 4. Open default web browser to localhost:3000
echo Opening virtual showroom in your browser...
start http://localhost:3000

echo.
echo ==========================================================
echo Launch complete! Keep this window open while browsing.
echo Press any key in this window to exit and close servers.
echo ==========================================================
pause >nul

:: Clean up node processes started by the batch file on exit
taskkill /FI "WINDOWTITLE eq LUXORA API Server*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq LUXORA Showroom Client*" /F >nul 2>&1
exit
