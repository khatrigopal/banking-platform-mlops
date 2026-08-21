from flask import Flask, render_template

app = Flask(__name__)

@app.route("/")
def home():
    return render_template("home.html")

@app.route("/fraud")
def fraud():
    return render_template("fraud.html")

@app.route("/assistant")
def assistant():
    return render_template("assistant.html")

@app.route("/health")
def health():
    return {"status": "UP"}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)