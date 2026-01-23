@echo off
chcp 65001 >nul
cls
echo ========================================
echo  🔍 Verifica Installazione
echo ========================================
echo.

echo [1/6] Verifica Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python NON installato
    echo    Scarica da: https://www.python.org/downloads/
) else (
    python --version
    echo ✅ Python OK
)
echo.

echo [2/6] Verifica pip...
python -m pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ pip NON installato
) else (
    python -m pip --version
    echo ✅ pip OK
)
echo.

echo [3/6] Verifica librerie Python...
echo.

python -c "import playwright" 2>nul
if %errorlevel% neq 0 (
    echo ❌ playwright - NON installato
) else (
    echo ✅ playwright - OK
)

python -c "import flask" 2>nul
if %errorlevel% neq 0 (
    echo ❌ flask - NON installato
) else (
    echo ✅ flask - OK
)

python -c "import flask_cors" 2>nul
if %errorlevel% neq 0 (
    echo ❌ flask-cors - NON installato
) else (
    echo ✅ flask-cors - OK
)

python -c "import pandas" 2>nul
if %errorlevel% neq 0 (
    echo ❌ pandas - NON installato
) else (
    echo ✅ pandas - OK
)

python -c "import openpyxl" 2>nul
if %errorlevel% neq 0 (
    echo ❌ openpyxl - NON installato
) else (
    echo ✅ openpyxl - OK
)

python -c "import numpy" 2>nul
if %errorlevel% neq 0 (
    echo ❌ numpy - NON installato
) else (
    echo ✅ numpy - OK
)

echo.
echo [4/6] Verifica Chromium...
python -c "from playwright.sync_api import sync_playwright; p = sync_playwright().start(); p.chromium.launch(); p.stop()" 2>nul
if %errorlevel% neq 0 (
    echo ❌ Chromium - NON installato
    echo    Esegui: python -m playwright install chromium
) else (
    echo ✅ Chromium - OK
)
echo.

echo [5/6] Verifica file necessari...
if exist "main.py" (
    echo ✅ main.py
) else (
    echo ❌ main.py - Mancante!
)

if exist "api_server.py" (
    echo ✅ api_server.py
) else (
    echo ❌ api_server.py - Mancante!
)

if exist "web-interface.html" (
    echo ✅ web-interface.html
) else (
    echo ❌ web-interface.html - Mancante!
)

if exist "requirements.txt" (
    echo ✅ requirements.txt
) else (
    echo ❌ requirements.txt - Mancante!
)

echo.
echo [6/6] Test rapido server...
echo    (Questo potrebbe richiedere 5 secondi...)
python -c "from flask import Flask; app = Flask(__name__); print('✅ Flask può avviarsi correttamente')" 2>nul
if %errorlevel% neq 0 (
    echo ❌ Flask non può avviarsi
) else (
    echo ✅ Server può avviarsi
)

echo.
echo ========================================
echo  📊 RIEPILOGO
echo ========================================
echo.

python -c "import playwright, flask, flask_cors, pandas, openpyxl, numpy" 2>nul
if %errorlevel% neq 0 (
    echo ⚠️  ALCUNE LIBRERIE MANCANO!
    echo    Esegui setup.bat per installarle
) else (
    echo ✅ Tutte le librerie sono installate!
    echo    Puoi eseguire START.bat per avviare il programma
)

echo.
pause
