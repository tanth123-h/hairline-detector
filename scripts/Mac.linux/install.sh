#!/bin/bash

echo "==============================="
echo "Hairline Detector Installer"
echo "==============================="

echo "Checking Python..."

python3 --version

echo "Creating virtual environment..."

python3 -m venv venv

echo "Activating environment..."

source venv/bin/activate

echo "Installing dependencies..."

pip install --upgrade pip
pip install -r requirements.txt

echo "Installation complete!"
echo "Run the system with: ./run.sh"