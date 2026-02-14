# Google Maps Scraper - PowerShell Setup Script
# For Windows 10/11 and Surface Laptop Go

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Google Maps Scraper - SETUP" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
Write-Host "[1/5] Checking Python..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host $pythonVersion -ForegroundColor Green
    Write-Host "Python found!" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Python is not installed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Download Python from: https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "IMPORTANT: Select 'Add Python to PATH' during installation" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press ENTER to exit"
    exit 1
}
Write-Host ""

# Check if pip is installed
Write-Host "[2/5] Checking pip..." -ForegroundColor Yellow
try {
    $pipVersion = python -m pip --version 2>&1
    Write-Host $pipVersion -ForegroundColor Green
    Write-Host "pip found!" -ForegroundColor Green
} catch {
    Write-Host "ERROR: pip is not installed!" -ForegroundColor Red
    Write-Host "Installing pip..." -ForegroundColor Yellow
    python -m ensurepip --default-pip
}
Write-Host ""

# Upgrade pip
Write-Host "[3/5] Upgrading pip..." -ForegroundColor Yellow
python -m pip install --upgrade pip --quiet
Write-Host "pip upgraded!" -ForegroundColor Green
Write-Host ""

# Install Python packages
Write-Host "[4/5] Installing Python libraries..." -ForegroundColor Yellow
Write-Host "This may take a few minutes..." -ForegroundColor Cyan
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
        Write-Host "$($pkg.Name) already installed" -ForegroundColor Gray
    } else {
        Write-Host "Installing $($pkg.Name)..." -ForegroundColor Yellow
        $packageToInstall = if ($pkg.Package) { $pkg.Package } else { $pkg.Name }
        python -m pip install "$packageToInstall==$($pkg.Version)"
    }
}

Write-Host ""
Write-Host "All Python libraries installed!" -ForegroundColor Green
Write-Host ""

# Install Playwright browsers
Write-Host "[5/5] Installing Chromium browser for Playwright..." -ForegroundColor Yellow
Write-Host "This may take a few minutes the first time..." -ForegroundColor Cyan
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
    Write-Host "Chromium already installed" -ForegroundColor Gray
    Write-Host "Updating Chromium (if available)..." -ForegroundColor Cyan
    python -m playwright install chromium
} else {
    Write-Host "Installing Chromium..." -ForegroundColor Yellow
    python -m playwright install chromium
    Write-Host "Chromium installed!" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " SETUP COMPLETE!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "   1. Run START.bat to start the program"
Write-Host "   2. Open your browser at http://localhost:5001"
Write-Host "   3. Start searching on Google Maps!"
Write-Host ""
Write-Host "Command line usage:" -ForegroundColor Yellow
Write-Host '   python main.py -s "restaurants Milan" -t 20'
Write-Host ""
Read-Host "Press ENTER to close"
