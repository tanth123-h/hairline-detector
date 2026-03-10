from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
import gspread
from datetime import datetime
import paho.mqtt.client as mqtt
import json
import threading
import base64


app = FastAPI()

# =========================
# CORS
# =========================
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# =========================
# GOOGLE SHEET
# =========================
gc = gspread.service_account(
    filename="backend/google_credentials.json"
)
sh = gc.open("Hairline_Results")
sheet = sh.sheet1

# Header (only once)
if sheet.cell(1, 1).value is None:
    sheet.append_row(["Time", "Name", "Class", "Result"])

# =========================
# LIVE STATE
# =========================
live_state = {
    "p": 0,
    "np": 0,
    "result": "WAITING"
}

# =========================
# MQTT CALLBACK
# =========================
def on_message(client, userdata, msg):
    global live_state

    data = json.loads(msg.payload.decode())

    live_state["p"] = data.get("p", 0)
    live_state["np"] = data.get("np", 0)
    live_state["result"] = data.get("result", "WAITING")

    print("MQTT RECEIVED:", live_state)

# =========================
# START MQTT
# =========================
def start_mqtt():
    client = mqtt.Client()
    client.on_message = on_message

    client.connect("localhost", 1883, 60)
    client.subscribe("hairline/result")

    client.loop_forever()

mqtt_thread = threading.Thread(target=start_mqtt)
mqtt_thread.daemon = True
mqtt_thread.start()

# =========================
# LIVE API
# =========================
@app.get("/live")
def live():
    return live_state

# =========================
# SUBMIT TO GOOGLE SHEET
# =========================
@app.post("/submit")
async def submit(data: dict):

    name = data.get("name", "")
    class_name = data.get("student_class", "")
    result = live_state["result"]

    time_now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    sheet.append_row([time_now, name, class_name, result])

    return {"saved": True}
