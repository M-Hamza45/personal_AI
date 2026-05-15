@echo off
title Hamza AI Assistant
color 0D
echo.
echo  ██╗  ██╗ █████╗ ███╗   ███╗███████╗ █████╗ 
echo  ██║  ██║██╔══██╗████╗ ████║╚══███╔╝██╔══██╗
echo  ███████║███████║██╔████╔██║  ███╔╝ ███████║
echo  ██╔══██║██╔══██║██║╚██╔╝██║ ███╔╝  ██╔══██║
echo  ██║  ██║██║  ██║██║ ╚═╝ ██║███████╗██║  ██║
echo  ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝╚═╝  ╚═╝
echo.
echo  AI Assistant - Starting...
echo  ================================
echo.

REM Check Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python not found! Please install Python 3.10+
    pause
    exit /b 1
)

REM Install dependencies
echo [1/3] Installing dependencies...
pip install -r requirements.txt -q

REM Check .env
if not exist .env (
    echo.
    echo [WARNING] .env file not found!
    echo  Copy .env.example to .env and add your GROQ_API_KEY
    echo.
    copy .env.example .env >nul
    echo  Created .env from template. Please edit it now.
    pause
)

echo.
echo [2/3] Starting Hamza AI Assistant...
echo  Open Chrome and go to: http://127.0.0.1:8000
echo.

REM Start server
cd backend
python main.py

pause
