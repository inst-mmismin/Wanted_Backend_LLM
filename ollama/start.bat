@echo off
REM Ollama 서버를 실행하고 사용할 모델을 미리 받아두는 스크립트입니다. (Windows)
REM
REM 사용법:
REM   ollama\start.bat

setlocal
set MODEL=gemma3:4b

REM 1) Ollama 설치 확인
where ollama >nul 2>nul
if errorlevel 1 (
    echo [오류] Ollama가 설치되어 있지 않습니다.
    echo        https://ollama.com/download 에서 설치한 뒤 다시 실행해 주세요.
    exit /b 1
)

REM 2) 모델 다운로드 (이미 있으면 즉시 통과)
echo [1/2] 모델 다운로드: %MODEL%
ollama pull %MODEL%
if errorlevel 1 (
    echo [오류] 모델 다운로드에 실패했습니다.
    exit /b 1
)

REM 3) Ollama 서버 실행
REM    Windows 설치 시 백그라운드 서비스가 자동 실행되는 경우가 많습니다.
REM    이미 떠 있으면 그대로 사용합니다.
curl -s http://localhost:11434/api/tags >nul 2>&1
if not errorlevel 1 (
    echo [2/2] Ollama가 이미 실행 중입니다 ^(http://localhost:11434^)
    echo        이 창은 그대로 두거나 닫아도 됩니다.
) else (
    echo [2/2] Ollama 서버 실행 ^(http://localhost:11434^)
    ollama serve
)

endlocal
