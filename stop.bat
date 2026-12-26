@echo off
title Autonomous AI Video Agency - Stop Script
echo ============================================
echo Stopping Autonomous AI Video Agency...
echo ============================================

echo.
echo Killing Python processes...
taskkill /f /im python.exe >nul 2>&1
echo [INFO] Python processes killed.

echo.
echo Killing Node.js processes...
taskkill /f /im node.exe >nul 2>&1
echo [INFO] Node.js processes killed.

echo.
echo ============================================
echo Application Stopped!
echo ============================================
echo.
pause