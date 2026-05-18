"""백엔드 서버 (Flask)

작성한 API 명세를 바탕으로 백엔드 서버를 구축합니다.

[참고] Ollama API 공식 문서:
    https://github.com/ollama/ollama/blob/main/docs/api.md

실행:
    python backend/app.py
"""

from flask import Flask, jsonify, request
from flask_cors import CORS
import requests

OLLAMA_URL = "http://localhost:11434/api/generate"
OLLAMA_MODEL = "gemma3:4b"

app = Flask(__name__)
CORS(app)


@app.route("", methods=[""])
def ping():
    """프론트의 'PING 보내기' 버튼 클릭을 받아 카운트를 1 증가시켜 돌려줌"""
    return jsonify({"KEY1": "VALUE1", "KEY2": "VALUE2", "KEY...": "VALUE..."})


@app.route("", methods=[""])
def chat():
    """프론트에서 받은 메시지를 Ollama에 보내고, 답변을 그대로 프론트로 돌려줌"""
    
    FROM_FRONT = None 
    ollama_response = None

    return jsonify({"KEY1": "VALUE1", "KEY2": "VALUE2", "KEY...": "VALUE..."})
    

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000, debug=True)
