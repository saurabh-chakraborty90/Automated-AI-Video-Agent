#!/usr/bin/env pwsh
# Autonomous AI Video Agency - PowerShell Setup Script
Write-Host "=" * 60 -ForegroundColor Cyan
Write-Host "Autonomous AI Video Agency - Setup Script" -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor Cyan
Write-Host ""

# Check PowerShell version
Write-Host "Checking prerequisites..." -ForegroundColor Yellow

# Check Python
$pythonVersion = python --version 2>$null
if $LASTEXITCODE -ne 0 {
    Write-Host "[]" + "[ERROR] Python is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Please install Python from https://python.org" -ForegroundColor Gray
    return 1
}
Write-Host "[]" + "[OK] Python found" -ForegroundColor Green

# Check Node.js
Write-Host "Checking Node.js..." -NoNewline
node --version 2>$null
if $LASTEXITCODE -ne 0 {
    Write-Host " WARN] Node.js is not installed or not in PATH." -ForegroundColor Yellow
    Write-Host " https://nodejs.org for installation" -ForegroundColor Gray
} else {
    Write-Host " OK] Node.js found" -ForegroundColor Green
}

# Check FFmpeg
Write-Host "Checking FFmpeg..." -NoNewline
ffmpeg -version 2>$null
if $LASTEXITCODE -ne 0 {
    Write-Host " WARN] FFmpeg is not installed or not in PATH." -ForegroundColor Yellow
    Write-Host " https://ffmpeg.org for installation" -ForegroundColor Gray
} else {
    Write-Host " OK] FFmpeg found" -ForegroundColor Green
}

# Check Git
Write-Host "Checking Git..." -NoNewline
git --version 2>$null
if $LASTEXITCODE -ne 0 {
    Write-Host " WARN] Git is not installed or not in PATH." -ForegroundColor Yellow
} else {
    Write-Host " OK] Git found" -ForegroundColor Green
}

Write-Host ""

# Create Python virtual environment
Write-Host "Creating Python virtual environment..." -ForegroundColor Yellow
if (-not (Test-Path -Path ".venv")) {
    python -m venv .venv
    if $LASTEXITCODE -ne 0 {
        Write-Host "[]" + "[ERROR] Failed to create virtual environment." -ForegroundColor Red
        return 1
    }
    Write-Host "[]" + "[OK] Virtual environment created." -ForegroundColor Green
} else {
    Write-Host "[]" + "[OK] Virtual environment already exists." -ForegroundColor Green
}

Write-Host ""

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
. .venv\Scripts\Activate.ps1

Write-Host ""

# Install backend dependencies
Write-Host "Installing backend dependencies..." -ForegroundColor Yellow
pip install --upgrade pip >$null 2>&1
pip install fastapi uvicorn sqlalchemy alembic python-dotenv pydantic >$null 2>&1
if $LASTEXITCODE -ne 0 {
    Write-Host " WARN] Some backend dependencies may have failed to install." -ForegroundColor Yellow
    Write-Host " Trying continued installation..." -ForegroundColor Gray
    pip install fastapi uvicorn sqlalchemy alembic python-dotenv pydantic
}

# Install frontend dependencies
Write-Host "Installing frontend dependencies..." -ForegroundColor Yellow
npm install >$null 2>&1
if $LASTEXITCODE -ne 0 {
    Write-Host " WARN] Frontend dependencies may have failed to install." -ForegroundColor Yellow
}

# Initialize database
Write-Host "Initializing database..." -ForegroundColor Yellow
python -c "from app.core.database import init_db; init_db()"
if $LASTEXITCODE -ne 0 {
    Write-Host " WARN] Database initialization had issues." -ForegroundColor Yellow
}

# Create config directories
Write-Host "Creating config directories..." -ForegroundColor Yellow
mkdir config assets logs 2>$null | Out-Null

# Verify FFmpeg
Write-Host "Verifying FFmpeg..." -ForegroundColor Yellow
if (ffmpeg -version 2>$null) {
    Write-Host "[]" + "[OK] FFmpeg verified" -ForegroundColor Green
} else {
    Write-Host "[]" + "[WARN] FFmpeg not properly accessible" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=" * 60 -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Review and edit .env.example if needed" -ForegroundColor Gray
Write-Host "2. Run start.bat to launch the application" -ForegroundColor Gray
Write-Host "3. Open http://localhost:3000 in your browser" -ForegroundColor Gray
Write-Host "4. Open http://localhost:8000 for API documentation" -ForegroundColor Gray
Write-Host ""
pause