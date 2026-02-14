@echo off
chcp 65001 >nul
cls
echo ========================================
echo  Google Maps Scraper
echo ========================================
echo.

REM Check if setup was run
python -c "import playwright" 2>nul
if %errorlevel% neq 0 (
    echo WARNING: Setup not complete!
    echo.
    echo Run setup.bat first to install dependencies
    echo.
    pause
    exit /b 1
)

echo Checks passed!
echo.
echo Starting server...
echo.
echo When you see "Running on http://127.0.0.1:5001"
echo open your browser and go to: http://localhost:5001
echo.
echo Press CTRL+C to stop the server
echo.
echo ========================================
echo.

REM Start the server
python api_server.py

pause
