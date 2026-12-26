@echo off
title Autonomous AI Video Agency - Setup Script
echo ============================================
echo Autonomous AI Video Agency - Setup Script
echo ============================================

echo.
echo Checking prerequisites...

REM Check Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Python is not installed or not in PATH.
    echo Please install Python from https://python.org
    pause
    exit /b 1
)
echo [OK] Python found

REM Check Node.js
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [WARN] Node.js is not installed or not in PATH.
    echo Video generation features may be limited.
    echo https://nodejs.org for installation
) else (
    echo [OK] Node.js found
)

REM Check FFmpeg
ffmpeg -version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [WARN] FFmpeg is not installed or not in PATH.
    echo Video editing features will be limited.
    echo https://ffmpeg.org for installation
) else (
    echo [OK] FFmpeg found
)

REM Check Git
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [WARN] Git is not installed or not in PATH.
    echo Version control will be more manual.
) else (
    echo [OK] Git found
)

echo.
echo Creating Python virtual environment...

if not exist .venv (
    python -m venv .venv
    if %errorlevel% neq 0 (
        echo.
        echo [ERROR] Failed to create virtual environment.
        pause
        exit /b 1
    )
    echo [OK] Virtual environment created.
) else (
    echo [OK] Virtual environment already exists.
)

echo.
echo Activating virtual environment...
call .venv\Scripts\activate.bat

echo.
echo Installing backend dependencies...
pip install --upgrade pip >nul 2>&1
pip install fastapi uvicorn sqlalchemy alembic python-dotenv pydantic >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [WARN] Some backend dependencies may have failed to install.
    echo Trying continued installation...
    pip install fastapi uvicorn sqlalchemy alembic python-dotenv pydantic
)

echo.
echo Installing frontend dependencies...
npm install >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [WARN] Frontend dependencies may have failed to install.
)

echo.
echo Initializing database...
python -c "from app.core.database import init_db; init_db()"
if %errorlevel% neq 0 (
    echo.
    echo [WARN] Database initialization had issues.
)

echo.
echo Creating config directories...
mkdir config assets logs 2>nul

echo.
echo Verifying FFmpeg...
ffmpeg -version 2>&1 | find "ffmpeg" >nul && echo [OK] FFmpeg verified || echo [WARN] FFmpeg not properly accessible

echo.
echo ============================================
echo Setup Complete!
echo ============================================
echo.
echo Next steps:
echo 1. Review and edit .env.example if needed
echo 2. Run start.bat to launch the application
echo 3. Open http://localhost:3000 in your browser
echo 4. Open http://localhost:8000 for API documentation
echo.
pause