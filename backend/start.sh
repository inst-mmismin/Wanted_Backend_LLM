#!/bin/bash
# 백엔드(Flask) 실행 스크립트입니다. (Mac / Linux)
#
# 사용법:
#   bash backend/start.sh

set -e

# 이 스크립트가 어디에서 실행되든 프로젝트 루트로 이동합니다.
cd "$(dirname "$0")/.."

python backend/app.py
