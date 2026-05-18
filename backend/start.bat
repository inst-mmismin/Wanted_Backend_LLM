@echo off
REM 백엔드(Flask) 실행 스크립트입니다. (Windows)
REM
REM 사용법:
REM   backend\start.bat

REM 이 스크립트가 어디에서 실행되든 프로젝트 루트로 이동합니다.
cd /d "%~dp0\.."

python backend\app.py
