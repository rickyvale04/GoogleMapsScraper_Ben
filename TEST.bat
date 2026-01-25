@echo off
echo ================================================================
echo.
echo  TEST DIRETTO - Google Maps Scraper
echo.
echo  Questo script testa direttamente il programma
echo  per vedere gli errori in dettaglio.
echo.
echo ================================================================
echo.

REM Test con pochi risultati per andare veloce
echo Test: Cerca "pizzerie Roma" - 5 risultati
echo.
echo GUARDA IL BROWSER CHE SI APRE!
echo Dovrebbe:
echo  1. Aprire Google Maps
echo  2. Scrivere "pizzerie Roma" nella ricerca
echo  3. Premere Enter
echo  4. Scorrere i risultati
echo.
echo Se NON scrive niente, premi CTRL+C e guarda gli screenshot debug_*.png
echo.
pause

python main.py -s "pizzerie Roma" -t 5 -o test_result.csv

echo.
echo ================================================================
echo.
echo Test completato!
echo.
echo Controlla:
echo  1. File: test_result.csv (risultati)
echo  2. Screenshot: debug_*.png (per vedere cosa e' successo)
echo.
echo ================================================================
pause
