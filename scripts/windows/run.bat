@echo off

title Hairline Detector Runner

echo Starting Hairline Detector...

call venv\Scripts\activate

echo.
echo Starting MQTT Broker...

start cmd /k mosquitto -v

timeout /t 2 >nul

echo.
echo Starting FastAPI Backend...

start cmd /k uvicorn backend.main:app --reload --port 8000

timeout /t 2 >nul

echo.
echo Opening Web Interface...

start web\index.html

echo.
echo System Ready

pause