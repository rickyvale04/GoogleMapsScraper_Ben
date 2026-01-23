@echo off
chcp 65001 >nul
echo ========================================
echo  🚀 Google Maps Scraper - INSTALLAZIONE
echo ========================================
echo.

REM Check if Python is installed
echo [1/5] Controllo Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERRORE: Python non è installato!
    echo.
    echo 📥 Scarica Python da: https://www.python.org/downloads/
    echo ⚠️  IMPORTANTE: Durante l'installazione seleziona "Add Python to PATH"
    echo.
    pause
    exit /b 1
)
python --version
echo ✅ Python trovato!
echo.

REM Check if pip is installed
echo [2/5] Controllo pip...
python -m pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERRORE: pip non è installato!
    echo 📥 Installazione pip in corso...
    python -m ensurepip --default-pip
)
python -m pip --version
echo ✅ pip trovato!
echo.

REM Upgrade pip
echo [3/5] Aggiornamento pip...
python -m pip install --upgrade pip --quiet
echo ✅ pip aggiornato!
echo.

REM Install Python packages
echo [4/5] Installazione librerie Python...
echo ℹ️  Questo potrebbe richiedere alcuni minuti...
echo.

REM Check each package and install only if missing
python -c "import playwright" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installazione playwright...
    python -m pip install playwright==1.44.0
) else (
    echo ✓ playwright già installato
)

python -c "import flask" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installazione flask...
    python -m pip install flask==3.0.3
) else (
    echo ✓ flask già installato
)

python -c "import flask_cors" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installazione flask-cors...
    python -m pip install flask-cors==4.0.1
) else (
    echo ✓ flask-cors già installato
)

python -c "import pandas" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installazione pandas...
    python -m pip install pandas==2.2.2
) else (
    echo ✓ pandas già installato
)

python -c "import openpyxl" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installazione openpyxl...
    python -m pip install openpyxl==3.1.2
) else (
    echo ✓ openpyxl già installato
)

python -c "import numpy" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installazione numpy...
    python -m pip install "numpy==1.26.4"
) else (
    echo ✓ numpy già installato
)

echo.
echo ✅ Tutte le librerie Python sono installate!
echo.

REM Install Playwright browsers
echo [5/5] Installazione browser Chromium per Playwright...
echo ℹ️  Questo potrebbe richiedere alcuni minuti la prima volta...
echo.

REM Check if Chromium is already installed
python -c "from playwright.sync_api import sync_playwright; p = sync_playwright().start(); p.chromium.launch(); p.stop()" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installazione Chromium...
    python -m playwright install chromium
    echo ✅ Chromium installato!
) else (
    echo ✓ Chromium già installato
    echo ℹ️  Aggiornamento Chromium (se disponibile)...
    python -m playwright install chromium
)

echo.
echo ========================================
echo  ✅ INSTALLAZIONE COMPLETATA!
echo ========================================
echo.
echo 🎯 Prossimi passi:
echo    1. Esegui START.bat per avviare il programma
echo    2. Apri il browser su http://localhost:5000
echo    3. Inizia a cercare su Google Maps!
echo.
echo 📖 Per la linea di comando:
echo    python main.py -s "ristoranti Milano" -t 20
echo.
pause
