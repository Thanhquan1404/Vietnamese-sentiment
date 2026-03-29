from flask import Flask, request, jsonify
from flask_cors import CORS
from model.sentiment_pipeline import SentimentAnalyzer

app = Flask(__name__)
CORS(app)  # Cho phép mọi nguồn gốc (chỉ dùng trong dev)
analyzer = SentimentAnalyzer()

@app.route('/predict', methods=['POST'])
def predict():
    data = request.get_json()
    text = data.get('text', '')
    if not text:
        return jsonify({'error': 'Empty text'}), 400
    result = analyzer.predict(text)
    return jsonify(result)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5001, debug=True)