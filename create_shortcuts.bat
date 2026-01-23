@echo off
chcp 65001 >nul
echo ========================================
echo  🔗 Creazione Collegamenti Desktop
echo ========================================
echo.

set DESKTOP=%USERPROFILE%\Desktop
set SCRIPT_DIR=%~dp0

echo 📁 Desktop: %DESKTOP%
echo 📂 Directory Script: %SCRIPT_DIR%
echo.

REM Create shortcut for START.bat
echo Creazione collegamento "Google Maps Scraper"...
powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%DESKTOP%\Google Maps Scraper.lnk'); $Shortcut.TargetPath = '%SCRIPT_DIR%START.bat'; $Shortcut.WorkingDirectory = '%SCRIPT_DIR%'; $Shortcut.IconLocation = '%SystemRoot%\System32\SHELL32.dll,14'; $Shortcut.Save()"

if exist "%DESKTOP%\Google Maps Scraper.lnk" (
    echo ✅ Collegamento creato sul Desktop!
    echo.
    echo 🎯 Ora puoi:
    echo    1. Doppio click su "Google Maps Scraper" sul desktop
    echo    2. Il programma si avvierà automaticamente
    echo    3. Vai su http://localhost:5000
    echo.
) else (
    echo ❌ Errore nella creazione del collegamento
    echo.
)

echo ========================================
pause
