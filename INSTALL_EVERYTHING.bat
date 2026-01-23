@echo off
chcp 65001 >nul
cls
color 0A
echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║           🗺️  GOOGLE MAPS SCRAPER - INSTALLER                 ║
echo ║                                                                ║
echo ║              INSTALLAZIONE AUTOMATICA COMPLETA                 ║
echo ║              (Include Python + Tutte le Librerie)              ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo.
echo ⏱️  Tempo stimato: 3-7 minuti
echo 💾 Spazio richiesto: ~500 MB
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
pause
cls

REM ========================================
REM STEP 1: CHECK IF PYTHON IS ALREADY INSTALLED
REM ========================================
echo.
echo [1/5] 🔍 Controllo Python...
echo.

python --version >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Python già installato!
    python --version
    echo.
    goto SKIP_PYTHON_INSTALL
)

echo ⚠️  Python NON trovato. Installazione automatica...
echo.

REM ========================================
REM STEP 2: DOWNLOAD PYTHON
REM ========================================
echo [2/5] 📥 Download Python 3.10.11...
echo.

set PYTHON_VERSION=3.10.11
set PYTHON_INSTALLER=python-%PYTHON_VERSION%-amd64.exe
set PYTHON_URL=https://www.python.org/ftp/python/%PYTHON_VERSION%/%PYTHON_INSTALLER%

echo 🌐 URL: %PYTHON_URL%
echo.

REM Download using PowerShell
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%PYTHON_URL%' -OutFile '%TEMP%\%PYTHON_INSTALLER%' -UseBasicParsing}"

if not exist "%TEMP%\%PYTHON_INSTALLER%" (
    echo.
    echo ❌ ERRORE: Download fallito!
    echo.
    echo 💡 Soluzioni:
    echo    1. Controlla la connessione internet
    echo    2. Scarica manualmente da: https://www.python.org/downloads/
    echo    3. Installa Python 3.10 e ri-esegui questo script
    echo.
    pause
    exit /b 1
)

echo ✅ Download completato!
echo.

REM ========================================
REM STEP 3: INSTALL PYTHON SILENTLY
REM ========================================
echo [3/5] ⚙️  Installazione Python...
echo.
echo ⏳ Attendere... (può richiedere 2-3 minuti)
echo.

REM Install Python silently with:
REM - InstallAllUsers=0 (current user only, no admin needed)
REM - PrependPath=1 (add to PATH)
REM - Include_pip=1 (install pip)
REM - Include_test=0 (skip tests)
"%TEMP%\%PYTHON_INSTALLER%" /quiet InstallAllUsers=0 PrependPath=1 Include_pip=1 Include_test=0 Include_doc=0

REM Wait for installation to complete
timeout /t 5 /nobreak >nul

REM Refresh environment variables
call refreshenv >nul 2>&1

echo ✅ Python installato!
echo.

REM Clean up installer
del "%TEMP%\%PYTHON_INSTALLER%" >nul 2>&1

REM Verify installation
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ⚠️  ATTENZIONE: Python installato ma non trovato nel PATH
    echo.
    echo 🔄 CHIUDI questa finestra e RIAVVIA il computer
    echo    Poi ri-esegui questo script.
    echo.
    pause
    exit /b 1
)

echo 🎉 Python installato correttamente!
python --version
echo.

:SKIP_PYTHON_INSTALL

REM ========================================
REM STEP 4: UPGRADE PIP
REM ========================================
echo [4/5] 📦 Aggiornamento pip...
echo.

python -m pip install --upgrade pip --quiet --no-warn-script-location

if %errorlevel% neq 0 (
    echo ⚠️  Avviso: Impossibile aggiornare pip (continuo comunque...)
) else (
    echo ✅ pip aggiornato!
)
echo.

REM ========================================
REM STEP 5: INSTALL PYTHON PACKAGES
REM ========================================
echo [5/5] 📚 Installazione librerie Python...
echo.

if not exist "requirements.txt" (
    echo ❌ ERRORE: File requirements.txt non trovato!
    echo.
    echo 💡 Assicurati di essere nella cartella corretta del programma
    echo.
    pause
    exit /b 1
)

echo 📋 Installazione da requirements.txt...
echo.

REM Install packages
python -m pip install -r requirements.txt --quiet --no-warn-script-location

if %errorlevel% neq 0 (
    echo.
    echo ❌ ERRORE nell'installazione delle librerie!
    echo.
    echo 💡 Prova manualmente:
    echo    python -m pip install -r requirements.txt
    echo.
    pause
    exit /b 1
)

echo ✅ Librerie installate!
echo.

REM ========================================
REM STEP 6: INSTALL PLAYWRIGHT BROWSERS
REM ========================================
echo [6/6] 🌐 Installazione browser Playwright...
echo.
echo ⏳ Download Chromium... (può richiedere 2-3 minuti)
echo.

python -m playwright install chromium

if %errorlevel% neq 0 (
    echo.
    echo ⚠️  Avviso: Problemi con Playwright
    echo.
    echo 💡 Prova manualmente dopo:
    echo    python -m playwright install chromium
    echo.
    echo Il programma potrebbe funzionare comunque se hai Chrome installato.
    echo.
) else (
    echo ✅ Browser Chromium installato!
    echo.
)

REM ========================================
REM FINAL CHECK
REM ========================================
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 🎉🎉🎉  INSTALLAZIONE COMPLETATA CON SUCCESSO!  🎉🎉🎉
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 📦 Componenti installati:
echo.

REM Show Python version
python --version 2>nul
if %errorlevel% == 0 (
    echo    ✅ Python installato
) else (
    echo    ❌ Python non trovato
)

REM Check pip
python -m pip --version >nul 2>&1
if %errorlevel% == 0 (
    echo    ✅ pip installato
)

REM Check playwright
python -c "import playwright" >nul 2>&1
if %errorlevel% == 0 (
    echo    ✅ Playwright installato
)

REM Check pandas
python -c "import pandas" >nul 2>&1
if %errorlevel% == 0 (
    echo    ✅ Pandas installato
)

REM Check flask
python -c "import flask" >nul 2>&1
if %errorlevel% == 0 (
    echo    ✅ Flask installato
)

echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 🚀 PROSSIMI PASSI:
echo.
echo    1. Doppio click su START.bat
echo.
echo    2. Apri il browser e vai su:
echo       👉 http://localhost:5000
echo.
echo    3. Inizia a usare Google Maps Scraper!
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 💡 Nota: Se hai problemi, leggi LEGGIMI_WINDOWS.md
echo.
pause
