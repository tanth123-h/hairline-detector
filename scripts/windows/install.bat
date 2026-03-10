@echo off
title Hairline Detector Installer

echo =====================================
echo Hairline Detector Auto Installer
echo =====================================
echo.

:: -------------------------
:: Check Python
:: -------------------------

echo Checking Python...

python --version >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo Python is not installed.
    echo Please install Python from https://python.org
    pause
    exit
)

echo Python detected.
echo.

:: -------------------------
:: Check Mosquitto
:: -------------------------

echo Checking Mosquitto MQTT Broker...

mosquitto -h >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (

    echo Mosquitto not found.
    echo Installing Mosquitto...

    powershell -Command "Invoke-WebRequest https://mosquitto.org/files/binary/win64/mosquitto-2.0.18-install-windows-x64.exe -OutFile mosquitto_installer.exe"

    echo Running Mosquitto installer...

    start /wait mosquitto_installer.exe /S

    echo Mosquitto installed.

) ELSE (

    echo Mosquitto already installed.

)

echo.

:: -------------------------
:: Create Virtual Environment
:: -------------------------

echo Creating Python virtual environment...

python -m venv venv

echo Activating environment...

call venv\Scripts\activate

echo.

:: -------------------------
:: Install Dependencies
:: -------------------------

echo Installing Python packages...

pip install --upgrade pip
pip install -r requirements.txt

echo.

echo =====================================
echo Installation Complete
echo =====================================
echo.

echo To run the system type:
echo run.bat

pause