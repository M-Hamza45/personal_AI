#!/bin/bash
echo "================================"
echo "   Hamza AI Assistant"
echo "================================"
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] Python3 not found!"
    exit 1
fi

# Check .env
if [ ! -f ".env" ]; then
    echo "[WARNING] .env not found — creating from template"
    cp .env.example .env
    echo "Please edit .env and add your GROQ_API_KEY"
    read -p "Press Enter after editing..."
fi

echo "[1/2] Installing dependencies..."
pip install -r requirements.txt -q

echo "[2/2] Starting server..."
echo "Open Chrome: http://127.0.0.1:8000"
echo ""

cd backend && python3 main.py
