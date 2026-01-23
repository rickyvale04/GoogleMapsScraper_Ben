# Google Maps Scraper - PowerShell Setup Script
# For Windows 10/11 and Surface Laptop Go

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " 🚀 Google Maps Scraper - INSTALLAZIONE" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
Write-Host "[1/5] Controllo Python..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host $pythonVersion -ForegroundColor Green
    Write-Host "✅ Python trovato!" -ForegroundColor Green
} catch {
    Write-Host "❌ ERRORE: Python non è installato!" -ForegroundColor Red
    Write-Host ""
    Write-Host "📥 Scarica Python da: https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "⚠️  IMPORTANTE: Durante l'installazione seleziona 'Add Python to PATH'" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Premi INVIO per uscire"
    exit 1
}
Write-Host ""

# Check if pip is installed
Write-Host "[2/5] Controllo pip..." -ForegroundColor Yellow
try {
    $pipVersion = python -m pip --version 2>&1
    Write-Host $pipVersion -ForegroundColor Green
    Write-Host "✅ pip trovato!" -ForegroundColor Green
} catch {
    Write-Host "❌ ERRORE: pip non è installato!" -ForegroundColor Red
    Write-Host "📥 Installazione pip in corso..." -ForegroundColor Yellow
    python -m ensurepip --default-pip
}
Write-Host ""

# Upgrade pip
Write-Host "[3/5] Aggiornamento pip..." -ForegroundColor Yellow
python -m pip install --upgrade pip --quiet
Write-Host "✅ pip aggiornato!" -ForegroundColor Green
Write-Host ""

# Install Python packages
Write-Host "[4/5] Installazione librerie Python..." -ForegroundColor Yellow
Write-Host "ℹ️  Questo potrebbe richiedere alcuni minuti..." -ForegroundColor Cyan
Write-Host ""

# Function to check if a package is installed
function Test-PythonPackage {
    param($PackageName)
    python -c "import $PackageName" 2>$null
    return $LASTEXITCODE -eq 0
}

# Install packages only if missing
$packages = @(
    @{Name="playwright"; Version="1.44.0"},
    @{Name="flask"; Version="3.0.3"},
    @{Name="flask_cors"; Version="4.0.1"; Package="flask-cors"},
    @{Name="pandas"; Version="2.2.2"},
    @{Name="openpyxl"; Version="3.1.2"},
    @{Name="numpy"; Version="1.26.4"}
)

foreach ($pkg in $packages) {
    if (Test-PythonPackage $pkg.Name) {
        Write-Host "✓ $($pkg.Name) già installato" -ForegroundColor Gray
    } else {
        Write-Host "📦 Installazione $($pkg.Name)..." -ForegroundColor Yellow
        $packageToInstall = if ($pkg.Package) { $pkg.Package } else { $pkg.Name }
        python -m pip install "$packageToInstall==$($pkg.Version)"
    }
}

Write-Host ""
Write-Host "✅ Tutte le librerie Python sono installate!" -ForegroundColor Green
Write-Host ""

# Install Playwright browsers
Write-Host "[5/5] Installazione browser Chromium per Playwright..." -ForegroundColor Yellow
Write-Host "ℹ️  Questo potrebbe richiedere alcuni minuti la prima volta..." -ForegroundColor Cyan
Write-Host ""

# Check if Chromium is already installed
$chromiumInstalled = $false
try {
    python -c "from playwright.sync_api import sync_playwright; p = sync_playwright().start(); p.chromium.launch(); p.stop()" 2>$null
    if ($LASTEXITCODE -eq 0) {
        $chromiumInstalled = $true
    }
} catch {}

if ($chromiumInstalled) {
    Write-Host "✓ Chromium già installato" -ForegroundColor Gray
    Write-Host "ℹ️  Aggiornamento Chromium (se disponibile)..." -ForegroundColor Cyan
    python -m playwright install chromium
} else {
    Write-Host "📦 Installazione Chromium..." -ForegroundColor Yellow
    python -m playwright install chromium
    Write-Host "✅ Chromium installato!" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " ✅ INSTALLAZIONE COMPLETATA!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "🎯 Prossimi passi:" -ForegroundColor Yellow
Write-Host "   1. Esegui START.bat per avviare il programma"
Write-Host "   2. Apri il browser su http://localhost:5000"
Write-Host "   3. Inizia a cercare su Google Maps!"
Write-Host ""
Write-Host "📖 Per la linea di comando:" -ForegroundColor Yellow
Write-Host '   python main.py -s "ristoranti Milano" -t 20'
Write-Host ""
Read-Host "Premi INVIO per chiudere"
