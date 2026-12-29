@echo off
echo Installing dependencies...
echo.

npm install

if %errorlevel% neq 0 (
    echo.
    echo npm install failed!
    pause
    exit /b %errorlevel%
)

echo.
echo Installation completed successfully.
echo This file will now delete itself...

timeout /t 2 /nobreak >nul

del "%~f0"
