@echo off
chcp 65001 >nul
cls
echo ========================================
echo  🗺️  Google Maps Scraper
echo ========================================
echo.

REM Check if setup was run
python -c "import playwright" 2>nul
if %errorlevel% neq 0 (
    echo ⚠️  ATTENZIONE: Sembra che l'installazione non sia completa!
    echo.
    echo 📥 Esegui prima setup.bat per installare le dipendenze
    echo.
    pause
    exit /b 1
)

echo ✅ Controlli superati!
echo.
echo 🚀 Avvio del server...
echo.
echo ℹ️  Quando vedi "Running on http://127.0.0.1:5000"
echo    apri il browser e vai su: http://localhost:5000
echo.
echo ⚠️  Per fermare il server premi CTRL+C
echo.
echo ========================================
echo.

REM Start the server
python api_server.py

pause
