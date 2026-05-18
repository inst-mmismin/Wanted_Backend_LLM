#!/bin/bash
# 프론트엔드 정적 파일 서버 실행 스크립트입니다. (Mac / Linux)
#
# 파이썬에 내장된 간단한 HTTP 서버를 사용합니다.
# 사용법:
#   bash frontend/start.sh
#
# 실행 후 브라우저에서 http://localhost:5500 접속.

set -e

cd "$(dirname "$0")"
python3 -m http.server 5500
