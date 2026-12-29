@echo off
title Development Server

echo ========================================
echo       Starting Development Server
echo ========================================
echo.

REM Start npm run dev in the current folder
start "NPM Dev Server" cmd /k "npm run dev"

echo Waiting for server on localhost:3000...
echo.

:CHECK_SERVER
timeout /t 2 /nobreak >nul

REM Check whether localhost:3000 is open
powershell -NoProfile -Command "try { $c = New-Object Net.Sockets.TcpClient; $c.Connect('127.0.0.1',3000); $c.Close(); exit 0 } catch { exit 1 }"

if %errorlevel% equ 0 goto SERVER_READY

goto CHECK_SERVER

:SERVER_READY
echo.
echo ========================================
echo Server is running on localhost:3000
echo Opening Google Chrome...
echo ========================================
echo.

start chrome "http://localhost:3000"

exit