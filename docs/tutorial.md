# Beginner Tutorial

This project detects hairline conditions using AI.

## Step 1

Camera captures the hairline image.

## Step 2

CIRA Core runs YOLO model.

## Step 3

Detection results are sent using MQTT.

Example:

{
"p":1,
"np":0
"result":"PASS"
}

## Step 4

FastAPI backend receives the message.

## Step 5

Website requests data using:

/live

## Step 6

User submits result to Google Sheets.