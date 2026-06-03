# Hairline Detector

An AI-powered **Hairline Detection System** built using **CIRA Core**, **YOLO**, **MQTT**, **FastAPI**, and a **Web Interface** that allows users to submit detection results to **Google Sheets**.

This project demonstrates a full pipeline from **AI detection → backend processing → web visualization → data storage**.

---

# Project Overview

The Hairline Detector system automatically detects hairline conditions using an AI model trained in **CIRA Core**.  

The detection results are transmitted in real time using **MQTT**, processed by a **FastAPI backend**, displayed on a **web dashboard**, and optionally saved to **Google Sheets** for record keeping.

This project is designed as a **real-world AI + IoT + Web integration system**.

---

# Features

• Real-time hairline detection results  
• MQTT communication from CIRA Core  
• FastAPI backend server  
• Web interface dashboard  
• Google Sheets result storage  
• Easy to deploy locally  
• Beginner friendly architecture  

---

# System Architecture

The system consists of five major components:

1. Camera
2. CIRA Core AI model
3. MQTT message broker
4. FastAPI backend server
5. Web interface dashboard


Camera
↓
CIRA Core (YOLO model)
↓ MQTT
FastAPI Backend
↓
Web Interface
↓
Google Sheets Database


---

# How Hairline Detection Works

1. The **camera captures a hairline image**
2. The image is processed by the **YOLO model inside CIRA Core**
3. The AI detects hairline condition

Possible outputs:

PASS  
NOT PASS

4. CIRA Core sends the detection result through **MQTT**

Example message:


{
"p": 1,
"np": 0
"result":"PASS"
}


5. The **FastAPI backend receives the MQTT message**
6. The backend updates the **current live detection state**
7. The **website fetches the live result**
8. The user can submit their name/class to **Google Sheets**

---

# Repository Structure


hairline-detector
│
├── README.md
├── LICENSE
├── requirements.txt
├── .gitignore
│
├── backend
│ └── main.py
│
├── web
│ └── index.html
│
├── docs
│ ├── architecture.md
│ ├── tutorial.md
│ └── api.md
│
└── examples
└── mqtt_message_example.json

---

# Quick Start

git clone https://github.com/tanth123-h/hairline-detector

cd hairline-detector

Windows:
scripts/windows/install.bat
scripts/windows/run.bat

Linux / Mac:
./scripts/linux/install.sh
./scripts/linux/run.sh

---

# Installation Guide

This project works on:

• Windows  
• Mac  
• Linux  

---

# Quick Install (One Click)

Windows:

install.bat

Mac / Linux:

./install.sh

Run system:

Windows:
run.bat

Mac / Linux:
./run.sh

---

# 1 Install Python

Download Python 3.10 or newer

https://www.python.org/downloads/

Verify installation:


python --version


---

# 2 Clone the Repository


git clone https://github.com/YOUR_USERNAME/hairline-detector.git

cd hairline-detector


---

# 3 Create Virtual Environment

## Windows


python -m venv venv
venv\Scripts\activate


## Mac / Linux


python3 -m venv venv
source venv/bin/activate


---

# 4 Install Dependencies


pip install -r requirements.txt


Dependencies include:

• FastAPI  
• Uvicorn  
• MQTT client  
• Google Sheets API  

---

# 5 Install MQTT Broker (Mosquitto)

Download:

https://mosquitto.org/download/

After installation run:


mosquitto -v


You should see:


mosquitto version x.x starting
Opening ipv4 listen socket on port 1883


This means the broker is running.

---

# 6 Configure Google Sheets Integration

1 Create a **Google Cloud Project**

2 Enable:


Google Sheets API


3 Create a **Service Account**

4 Download the credentials JSON file

5 Place it inside:


backend/google_credentials.json


6 Share your spreadsheet with the service account email.

Example:


my-service@project.iam.gserviceaccount.com


---

# 7 Create Google Spreadsheet

Create a sheet called:


Hairline_Results


Columns will be automatically added:

| Time | Name | Class | Result |

---

# Running the Project

---

# Step 1 Start MQTT Broker


mosquitto -v


---

# Step 2 Run Backend Server

Navigate to backend folder:


cd backend


Start FastAPI:


uvicorn main:app --reload --port 8000


Backend will run at:


http://127.0.0.1:8000


---

# Step 3 Open Website

Open the frontend file:


web/index.html


Or host it with any web server.

---

# API Endpoints

## Get Live Result


GET /live


Example response:


{
"p":1,
"np":0,
"result":"PASS"
}


---

# Submit Result


POST /submit


Request body:


{
"name":"John",
"student_class":"A1"
}


Response:


{
"saved":true
}


---

# MQTT Communication

Topic used:


hairline/result


Example message from CIRA Core:


{
"p":1,
"np":0
}


Where:

p = pass detection count  
np = not pass detection count  

---

# Example Workflow

1 Camera captures hairline image  
2 CIRA Core runs YOLO model  
3 Detection result is generated  
4 Result sent through MQTT  
5 Backend receives message  
6 Website displays result  
7 User enters name and class  
8 Data saved to Google Sheets  

---

# Troubleshooting

## MQTT Not Working

Check if broker is running:


mosquitto -v


---

## Backend Cannot Receive MQTT

Verify topic name:


hairline/result


---

## Google Sheets Permission Error

Make sure you shared the spreadsheet with the service account email.

---

## CORS Error

Ensure backend CORS is enabled in FastAPI.

---

# Contributing

Contributions are welcome.

Steps:

1 Fork the repository  
2 Create a feature branch  


git checkout -b feature-name


3 Commit your changes  


git commit -m "add feature"


4 Push branch


git push origin feature-name


5 Open a Pull Request.

---

# Future Improvements

Possible upgrades:

• Real-time camera streaming  
• AI performance dashboard  
• Docker deployment  
• Cloud hosting  
• User authentication  
• Mobile UI  

---

# License

This project is licensed under the **MIT License**.

You are free to use, modify, and distribute this software.

---

# Acknowledgements

• CIRA Core  
• FastAPI  
• MQTT Mosquitto  
• Google Sheets API  

---

# Author

Developed as an AI + IoT integration project.
