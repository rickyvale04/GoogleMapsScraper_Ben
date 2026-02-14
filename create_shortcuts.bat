@echo off
chcp 65001 >nul
echo ========================================
echo  Create Desktop Shortcuts
echo ========================================
echo.

set DESKTOP=%USERPROFILE%\Desktop
set SCRIPT_DIR=%~dp0

echo Desktop: %DESKTOP%
echo Script Directory: %SCRIPT_DIR%
echo.

REM Create shortcut for START.bat
echo Creating shortcut "Google Maps Scraper"...
powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%DESKTOP%\Google Maps Scraper.lnk'); $Shortcut.TargetPath = '%SCRIPT_DIR%START.bat'; $Shortcut.WorkingDirectory = '%SCRIPT_DIR%'; $Shortcut.IconLocation = '%SystemRoot%\System32\SHELL32.dll,14'; $Shortcut.Save()"

if exist "%DESKTOP%\Google Maps Scraper.lnk" (
    echo Shortcut created on Desktop!
    echo.
    echo Now you can:
    echo    1. Double-click "Google Maps Scraper" on the desktop
    echo    2. The program will start automatically
    echo    3. Go to http://localhost:5001
    echo.
) else (
    echo Error creating shortcut
    echo.
)

echo ========================================
pause
