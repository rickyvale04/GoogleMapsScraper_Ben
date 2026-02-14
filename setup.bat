@echo off
chcp 65001 >nul
echo ========================================
echo  Google Maps Scraper - SETUP
echo ========================================
echo.

REM Check if Python is installed
echo [1/5] Checking Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed!
    echo.
    echo Download Python from: https://www.python.org/downloads/
    echo IMPORTANT: Select "Add Python to PATH" during installation
    echo.
    pause
    exit /b 1
)
python --version
echo Python found!
echo.

REM Check if pip is installed
echo [2/5] Checking pip...
python -m pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: pip is not installed!
    echo Installing pip...
    python -m ensurepip --default-pip
)
python -m pip --version
echo pip found!
echo.

REM Upgrade pip
echo [3/5] Upgrading pip...
python -m pip install --upgrade pip --quiet
echo pip upgraded!
echo.

REM Install Python packages
echo [4/5] Installing Python libraries...
echo This may take a few minutes...
echo.

REM Check each package and install only if missing
python -c "import playwright" 2>nul
if %errorlevel% neq 0 (
    echo Installing playwright...
    python -m pip install playwright==1.44.0
) else (
    echo playwright already installed
)

python -c "import flask" 2>nul
if %errorlevel% neq 0 (
    echo Installing flask...
    python -m pip install flask==3.0.3
) else (
    echo flask already installed
)

python -c "import flask_cors" 2>nul
if %errorlevel% neq 0 (
    echo Installing flask-cors...
    python -m pip install flask-cors==4.0.1
) else (
    echo flask-cors already installed
)

python -c "import pandas" 2>nul
if %errorlevel% neq 0 (
    echo Installing pandas...
    python -m pip install pandas==2.2.2
) else (
    echo pandas already installed
)

python -c "import openpyxl" 2>nul
if %errorlevel% neq 0 (
    echo Installing openpyxl...
    python -m pip install openpyxl==3.1.2
) else (
    echo openpyxl already installed
)

python -c "import numpy" 2>nul
if %errorlevel% neq 0 (
    echo Installing numpy...
    python -m pip install "numpy==1.26.4"
) else (
    echo numpy already installed
)

echo.
echo All Python libraries installed!
echo.

REM Install Playwright browsers
echo [5/5] Installing Chromium browser for Playwright...
echo This may take a few minutes the first time...
echo.

REM Check if Chromium is already installed
python -c "from playwright.sync_api import sync_playwright; p = sync_playwright().start(); p.chromium.launch(); p.stop()" 2>nul
if %errorlevel% neq 0 (
    echo Installing Chromium...
    python -m playwright install chromium
    echo Chromium installed!
) else (
    echo Chromium already installed
    echo Updating Chromium (if available)...
    python -m playwright install chromium
)

echo.
echo ========================================
echo  SETUP COMPLETE!
echo ========================================
echo.
echo Next steps:
echo    1. Run START.bat to start the program
echo    2. Open your browser at http://localhost:5001
echo    3. Start searching on Google Maps!
echo.
echo Command line usage:
echo    python main.py -s "restaurants Milan" -t 20
echo.
pause
