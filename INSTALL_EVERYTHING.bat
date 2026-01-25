@echo off
cls
echo ================================================================
echo.
echo           GOOGLE MAPS SCRAPER - INSTALLER
echo.
echo              INSTALLAZIONE AUTOMATICA COMPLETA
echo              (Include Python + Tutte le Librerie)
echo.
echo ================================================================
echo.
echo  Tempo stimato: 3-7 minuti
echo  Spazio richiesto: ~500 MB
echo.
echo ================================================================
echo.
pause
cls

REM ========================================
REM STEP 1: CHECK PYTHON VERSION
REM ========================================
echo.
echo [1/6] Controllo versione Python...
echo.

set REQUIRED_PYTHON_VERSION=3.10
set PYTHON_FOUND=0
set PYTHON_VERSION_OK=0

REM Check if python exists
python --version >nul 2>&1
if %errorlevel% == 0 (
    set PYTHON_FOUND=1

    REM Get Python version
    for /f "tokens=2" %%i in ('python --version 2^>^&1') do set CURRENT_PYTHON_VERSION=%%i

    echo [INFO] Python trovato: %CURRENT_PYTHON_VERSION%
    echo.

    REM Check if version starts with 3.10
    echo %CURRENT_PYTHON_VERSION% | findstr /B "3.10" >nul
    if %errorlevel% == 0 (
        set PYTHON_VERSION_OK=1
        echo [OK] Versione Python corretta (3.10.x)
        echo.
        goto SKIP_PYTHON_INSTALL
    ) else (
        echo [!] ATTENZIONE: Versione Python NON compatibile!
        echo    Installata: %CURRENT_PYTHON_VERSION%
        echo    Richiesta:  3.10.x
        echo.
        echo [ACTION] Disinstallazione automatica in corso...
        echo.
        goto UNINSTALL_PYTHON
    )
) else (
    echo [!] Python NON trovato.
    echo [ACTION] Installazione Python 3.10.11 in corso...
    echo.
    goto DOWNLOAD_PYTHON
)

REM ========================================
REM STEP 2: UNINSTALL INCOMPATIBLE PYTHON
REM ========================================
:UNINSTALL_PYTHON
echo [2/6] Disinstallazione Python %CURRENT_PYTHON_VERSION%...
echo.
echo Questo puo' richiedere 1-2 minuti...
echo.

REM Try multiple uninstall methods

REM Method 1: Try with WinGet (Windows 10/11)
echo Tentativo 1: WinGet...
winget uninstall --name "Python 3" --silent >nul 2>&1
timeout /t 2 /nobreak >nul

REM Method 2: Try with WMIC
echo Tentativo 2: WMIC...
wmic product where "name like 'Python 3%%'" call uninstall /nointeractive >nul 2>&1
timeout /t 2 /nobreak >nul

REM Method 3: Try to find Python installer in AppData
echo Tentativo 3: Ricerca uninstaller...
set UNINSTALLER_FOUND=0

REM Check common Python installation paths
if exist "%LOCALAPPDATA%\Programs\Python\Python3*\unins*.exe" (
    for /f "delims=" %%i in ('dir /b /s "%LOCALAPPDATA%\Programs\Python\Python3*\unins*.exe" 2^>nul') do (
        echo Trovato uninstaller: %%i
        "%%i" /SILENT
        set UNINSTALLER_FOUND=1
        timeout /t 3 /nobreak >nul
    )
)

REM Check Program Files
if exist "%ProgramFiles%\Python3*\unins*.exe" (
    for /f "delims=" %%i in ('dir /b /s "%ProgramFiles%\Python3*\unins*.exe" 2^>nul') do (
        echo Trovato uninstaller: %%i
        "%%i" /SILENT
        set UNINSTALLER_FOUND=1
        timeout /t 3 /nobreak >nul
    )
)

REM Wait for uninstallation to complete
timeout /t 5 /nobreak >nul

REM Verify Python was removed
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo.
    echo [!] ATTENZIONE: Python ancora presente dopo disinstallazione.
    echo.
    echo ISTRUZIONI MANUALI:
    echo    1. Apri: Impostazioni ^> App ^> App installate
    echo    2. Cerca "Python"
    echo    3. Clicca "Disinstalla"
    echo    4. Ri-esegui questo script
    echo.
    pause
    exit /b 1
) else (
    echo [OK] Python disinstallato con successo!
    echo.
)

REM ========================================
REM STEP 3: DOWNLOAD PYTHON 3.10.11
REM ========================================
:DOWNLOAD_PYTHON
echo [3/6] Download Python 3.10.11...
echo.

set PYTHON_VERSION=3.10.11
set PYTHON_INSTALLER=python-%PYTHON_VERSION%-amd64.exe
set PYTHON_URL=https://www.python.org/ftp/python/%PYTHON_VERSION%/%PYTHON_INSTALLER%

echo URL: %PYTHON_URL%
echo.

REM Download using PowerShell
echo Download in corso... (puo' richiedere 1-2 minuti)
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%PYTHON_URL%' -OutFile '%TEMP%\%PYTHON_INSTALLER%' -UseBasicParsing}"

if not exist "%TEMP%\%PYTHON_INSTALLER%" (
    echo.
    echo [ERRORE] Download fallito!
    echo.
    echo Soluzioni:
    echo    1. Controlla la connessione internet
    echo    2. Scarica manualmente da: https://www.python.org/downloads/
    echo    3. Installa Python 3.10 e ri-esegui questo script
    echo.
    pause
    exit /b 1
)

echo [OK] Download completato!
echo.

REM ========================================
REM STEP 4: INSTALL PYTHON 3.10.11
REM ========================================
echo [4/6] Installazione Python 3.10.11...
echo.
echo Attendere... (puo' richiedere 2-3 minuti)
echo.

REM Install Python silently with:
REM - InstallAllUsers=0 (current user only, no admin needed)
REM - PrependPath=1 (add to PATH)
REM - Include_pip=1 (install pip)
REM - Include_test=0 (skip tests)
"%TEMP%\%PYTHON_INSTALLER%" /quiet InstallAllUsers=0 PrependPath=1 Include_pip=1 Include_test=0 Include_doc=0

REM Wait for installation to complete
timeout /t 10 /nobreak >nul

REM Refresh environment variables
call refreshenv >nul 2>&1

REM Close and reopen command prompt environment
set PATH=%LOCALAPPDATA%\Programs\Python\Python310;%LOCALAPPDATA%\Programs\Python\Python310\Scripts;%PATH%

echo [OK] Python installato!
echo.

REM Clean up installer
del "%TEMP%\%PYTHON_INSTALLER%" >nul 2>&1

REM Verify installation
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [!] ATTENZIONE: Python installato ma non trovato nel PATH
    echo.
    echo SOLUZIONE:
    echo    1. CHIUDI questa finestra
    echo    2. RIAVVIA il computer
    echo    3. Ri-esegui questo script
    echo.
    pause
    exit /b 1
)

echo [OK] Python installato correttamente!
for /f "tokens=2" %%i in ('python --version 2^>^&1') do echo    Versione: %%i
echo.

:SKIP_PYTHON_INSTALL

REM ========================================
REM STEP 5: UPGRADE PIP
REM ========================================
echo [5/6] Aggiornamento pip...
echo.

python -m pip install --upgrade pip --quiet --no-warn-script-location

if %errorlevel% neq 0 (
    echo [!] Avviso: Impossibile aggiornare pip (continuo comunque...)
) else (
    echo [OK] pip aggiornato!
)
echo.

REM ========================================
REM STEP 6: INSTALL PYTHON PACKAGES
REM ========================================
echo [6/6] Installazione librerie Python...
echo.

if not exist "requirements.txt" (
    echo [ERRORE] File requirements.txt non trovato!
    echo.
    echo Assicurati di essere nella cartella corretta del programma
    echo.
    pause
    exit /b 1
)

echo Installazione da requirements.txt...
echo Questo puo' richiedere 2-3 minuti...
echo.

REM Install packages
python -m pip install -r requirements.txt --quiet --no-warn-script-location

if %errorlevel% neq 0 (
    echo.
    echo [ERRORE] Errore nell'installazione delle librerie!
    echo.
    echo Prova manualmente:
    echo    python -m pip install -r requirements.txt
    echo.
    pause
    exit /b 1
)

echo [OK] Librerie installate!
echo.

REM ========================================
REM STEP 7: INSTALL PLAYWRIGHT BROWSERS
REM ========================================
echo [7/7] Installazione browser Playwright...
echo.
echo Download Chromium... (puo' richiedere 2-3 minuti)
echo.

python -m playwright install chromium

if %errorlevel% neq 0 (
    echo.
    echo [!] Avviso: Problemi con Playwright
    echo.
    echo Prova manualmente dopo:
    echo    python -m playwright install chromium
    echo.
    echo Il programma potrebbe funzionare comunque se hai Chrome installato.
    echo.
) else (
    echo [OK] Browser Chromium installato!
    echo.
)

REM ========================================
REM FINAL CHECK
REM ========================================
echo.
echo ================================================================
echo.
echo    INSTALLAZIONE COMPLETATA CON SUCCESSO!
echo.
echo ================================================================
echo.
echo Componenti installati:
echo.

REM Show Python version
python --version 2>nul
if %errorlevel% == 0 (
    for /f "tokens=2" %%i in ('python --version 2^>^&1') do echo    [OK] Python %%i
) else (
    echo    [X] Python non trovato
)

REM Check pip
python -m pip --version >nul 2>&1
if %errorlevel% == 0 (
    echo    [OK] pip installato
)

REM Check playwright
python -c "import playwright" >nul 2>&1
if %errorlevel% == 0 (
    echo    [OK] Playwright installato
)

REM Check pandas
python -c "import pandas" >nul 2>&1
if %errorlevel% == 0 (
    echo    [OK] Pandas installato
)

REM Check flask
python -c "import flask" >nul 2>&1
if %errorlevel% == 0 (
    echo    [OK] Flask installato
)

echo.
echo ================================================================
echo.
echo PROSSIMI PASSI:
echo.
echo    1. Doppio click su START.bat
echo.
echo    2. Apri il browser e vai su:
echo       http://localhost:5000
echo.
echo    3. Compila TUTTI i campi:
echo       - Query: "ristoranti"
echo       - Citta': "Milano"  (OBBLIGATORIO!)
echo       - Risultati: 50
echo.
echo    4. Click "Avvia Ricerca" e aspetta!
echo.
echo ================================================================
echo.
echo Nota: Se hai problemi, leggi LEGGIMI_WINDOWS.md
echo.
pause
