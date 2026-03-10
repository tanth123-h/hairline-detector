# System Architecture

The Hairline Detector system consists of four main components.

1. Camera
2. CIRA Core AI Detection
3. Backend Server
4. Web Interface

---

## Flow Diagram

Camera  
↓  
CIRA Core (YOLO Model)  
↓ MQTT Message  
FastAPI Backend  
↓  
Web Interface  
↓  
Google Sheets Storage  

---

## Component Description

### Camera

Captures image of the hairline.

### CIRA Core

Runs the trained YOLO model.

Detects:

p = pass detection  
np = not pass detection

### MQTT

MQTT is used to send detection results to the backend.

Topic used:

hairline/result

Example message:

{
"p":1,
"np":0
"result":"PASS"
}

### Backend

FastAPI receives MQTT messages and stores the latest detection.

API endpoints allow the website to fetch the result.

### Web Interface

Displays live detection result.

Allows user to submit name and class.

### Google Sheets

Final results are stored in a spreadsheet.