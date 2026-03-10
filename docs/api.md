# API Documentation

Base URL

http://localhost:8000

---

## GET /live

Returns current detection result.

Example response:

{
"p":1,
"np":0,
"result":"PASS"
}

---

## POST /submit

Submit student data.

Example request:

{
"name":"John",
"student_class":"A1"
}

Response:

{
"saved":true
}