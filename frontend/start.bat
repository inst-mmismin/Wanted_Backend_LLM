@echo off
REM 프론트엔드 정적 파일 서버 실행 스크립트입니다. (Windows)
REM
REM 파이썬에 내장된 간단한 HTTP 서버를 사용합니다.
REM 사용법:
REM   frontend\start.bat
REM
REM 실행 후 브라우저에서 http://localhost:5500 접속.

cd /d "%~dp0"
python -m http.server 5500
