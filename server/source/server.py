from flask import Flask, request, jsonify
from flask_cors import CORS
import uuid

app = Flask(__name__)
CORS(app, origins=[
  '*',
])

# Add Cache-Control header to all responses
@app.after_request
def add_cache_control_header(response):
    response.headers['Cache-Control'] = 'no-store'
    return response

# Hardcoded valid credentials
VALID_USERNAME = "admin"
VALID_PASSWORD = "password"

@app.route('/', methods=['GET'])
def default():
    return "Server is running"

@app.route('/login', methods=['POST'])
def login():
    data = request.get_json()
    username = data.get('username')
    password = data.get('password')

    if username == VALID_USERNAME and password == VALID_PASSWORD:
        secret = str(uuid.uuid4())
        return jsonify(success=True, secret=secret)
    else:
        return jsonify(success=False), 200

def create_app():
   return app
