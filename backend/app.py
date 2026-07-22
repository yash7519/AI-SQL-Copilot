from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return {
        "message": "Welcome to AI SQL Copilot 🚀"
    }

@app.route("/health")
def health():
    return {
        "status": "Running"
    }

if __name__ == "__main__":
    app.run(debug=True)