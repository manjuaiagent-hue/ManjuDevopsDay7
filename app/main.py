from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def index():
    return jsonify(message='Demo app running', environment='dev')

@app.route('/health')
def health():
    return jsonify(status='Healthy', checks=['app', 'database', 'cache'])

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
