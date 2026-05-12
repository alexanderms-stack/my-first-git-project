from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return "Hello from Docker! My Python app is running."

if __name__ == "__main__":
    # We use 0.0.0.0 so the app is accessible outside the Docker container
    app.run(host="0.0.0.0", port=5000)