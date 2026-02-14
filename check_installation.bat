@echo off
chcp 65001 >nul
cls
echo ========================================
echo  Installation Check
echo ========================================
echo.

echo [1/6] Checking Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Python NOT installed
    echo    Download from: https://www.python.org/downloads/
) else (
    python --version
    echo Python OK
)
echo.

echo [2/6] Checking pip...
python -m pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo pip NOT installed
) else (
    python -m pip --version
    echo pip OK
)
echo.

echo [3/6] Checking Python libraries...
echo.

python -c "import playwright" 2>nul
if %errorlevel% neq 0 (
    echo playwright - NOT installed
) else (
    echo playwright - OK
)

python -c "import flask" 2>nul
if %errorlevel% neq 0 (
    echo flask - NOT installed
) else (
    echo flask - OK
)

python -c "import flask_cors" 2>nul
if %errorlevel% neq 0 (
    echo flask-cors - NOT installed
) else (
    echo flask-cors - OK
)

python -c "import pandas" 2>nul
if %errorlevel% neq 0 (
    echo pandas - NOT installed
) else (
    echo pandas - OK
)

python -c "import openpyxl" 2>nul
if %errorlevel% neq 0 (
    echo openpyxl - NOT installed
) else (
    echo openpyxl - OK
)

python -c "import numpy" 2>nul
if %errorlevel% neq 0 (
    echo numpy - NOT installed
) else (
    echo numpy - OK
)

echo.
echo [4/6] Checking Chromium...
python -c "from playwright.sync_api import sync_playwright; p = sync_playwright().start(); p.chromium.launch(); p.stop()" 2>nul
if %errorlevel% neq 0 (
    echo Chromium - NOT installed
    echo    Run: python -m playwright install chromium
) else (
    echo Chromium - OK
)
echo.

echo [5/6] Checking required files...
if exist "main.py" (
    echo main.py - OK
) else (
    echo main.py - MISSING!
)

if exist "api_server.py" (
    echo api_server.py - OK
) else (
    echo api_server.py - MISSING!
)

if exist "config.py" (
    echo config.py - OK
) else (
    echo config.py - MISSING!
)

if exist "static\web-interface.html" (
    echo static\web-interface.html - OK
) else (
    echo static\web-interface.html - MISSING!
)

if exist "scraper\core.py" (
    echo scraper\core.py - OK
) else (
    echo scraper\core.py - MISSING!
)

if exist "api\server.py" (
    echo api\server.py - OK
) else (
    echo api\server.py - MISSING!
)

if exist "requirements.txt" (
    echo requirements.txt - OK
) else (
    echo requirements.txt - MISSING!
)

echo.
echo [6/6] Quick server test...
echo    (This may take 5 seconds...)
python -c "from flask import Flask; app = Flask(__name__); print('Flask can start correctly')" 2>nul
if %errorlevel% neq 0 (
    echo Flask cannot start
) else (
    echo Server can start
)

echo.
echo ========================================
echo  SUMMARY
echo ========================================
echo.

python -c "import playwright, flask, flask_cors, pandas, openpyxl, numpy" 2>nul
if %errorlevel% neq 0 (
    echo SOME LIBRARIES ARE MISSING!
    echo    Run setup.bat to install them
) else (
    echo All libraries installed!
    echo    Run START.bat to start the program
)

echo.
pause
