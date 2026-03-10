#!/bin/bash

echo "Starting Hairline Detector..."

source venv/bin/activate

echo "Starting MQTT..."
mosquitto -v &

sleep 2

echo "Starting Backend..."
uvicorn backend.main:app --reload --port 8000 &

sleep 2

echo "Opening Web Interface..."
xdg-open web/index.html 2>/dev/null || open web/index.html

echo "System started."