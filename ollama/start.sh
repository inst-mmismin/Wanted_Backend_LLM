#!/bin/bash
# Ollama 서버를 실행하고 사용할 모델을 미리 받아두는 스크립트입니다. (Mac / Linux)
#
# 사용법:
#   bash ollama/start.sh

set -e

MODEL="gemma3:4b"

# 1) Ollama 설치 확인
if ! command -v ollama >/dev/null 2>&1; then
  echo "[오류] Ollama가 설치되어 있지 않습니다."
  echo "       https://ollama.com/download 에서 설치한 뒤 다시 실행해 주세요."
  exit 1
fi

# 2) 모델 다운로드 (이미 있으면 즉시 통과)
echo "[1/2] 모델 다운로드: $MODEL"
ollama pull "$MODEL"

# 3) Ollama 서버 실행
#    Mac에서는 설치 시 메뉴바 앱이 자동으로 서버를 띄우는 경우가 있어
#    이미 떠 있으면 그대로 사용하고, 아니면 새로 띄웁니다.
if curl -s http://localhost:11434/api/tags >/dev/null 2>&1; then
  echo "[2/2] Ollama가 이미 실행 중입니다 (http://localhost:11434)"
  echo "       이 터미널은 그대로 두거나 닫아도 됩니다."
else
  echo "[2/2] Ollama 서버 실행 (http://localhost:11434)"
  ollama serve
fi
