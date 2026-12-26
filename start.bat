@echo off
title Autonomous AI Video Agency - Start Script
echo ============================================
echo Starting Autonomous AI Video Agency...
echo ============================================

echo.
echo Activating virtual environment...
call .venv\Scripts\activate.bat

echo.
echo Starting backend FastAPI server on port 8000...
cd backend
start /b python -m app.py --port 8000
cd ..

echo.
echo Starting frontend Next.js development server on port 3000...
cd frontend
start /b npm run dev
cd ..

echo.
echo Waiting for servers to start...
timeout /t 5 /nobreak >nul

echo.
echo ============================================
echo Application Started!
echo ============================================
echo.
echo Backend API: http://localhost:8000
echo API Documentation: http://localhost:8000/docs
echo Frontend Dashboard: http://localhost:3000
echo.
echo Press Ctrl+C to stop the application, or run stop.bat
echo.

:WAIT_LOOP
timeout /t 10 /nobreak >nul
goto WAIT_LOOP