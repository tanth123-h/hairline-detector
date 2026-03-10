@echo off
echo Starting Mosquitto...
start "" "C:\Program Files\mosquitto\mosquitto.exe"

timeout /t 2

echo Starting FastAPI...
start cmd /k python -m uvicorn main:app --port 8000

timeout /t 3

echo Opening browser...
start http://127.0.0.1:8000/live

echo.
echo ===== SYSTEM STARTED =====
pause
