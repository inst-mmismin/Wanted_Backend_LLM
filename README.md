# LLM 시스템 구축 실습

본 REPO는 백엔드 부트캠프 특강용 실습 프로젝트입니다.

**프론트엔드(HTML) → 백엔드(Flask) → LLM(Ollama)** 으로 이어지는 작은 LLM 시스템을 직접 만들어 봅니다.


---

## 1. 사전 준비

### 1.1 공통

- [Anaconda / Miniconda](https://docs.conda.io/projects/miniconda/en/latest/) 설치
- Git

### 1.2 Ollama 설치

운영체제별로 한 번만 설치하면 됩니다.

- Windows / Mac: https://ollama.com/download 에서 설치 파일 다운로드 후 설치
  - Windows + NVIDIA GPU 환경에서는 자동으로 GPU(CUDA)를 사용합니다. 추가 설정 불필요.
  - 설치 후 터미널(CMD / PowerShell / Terminal)에서 `ollama --version` 으로 확인.

### 1.3 파이썬 환경 만들기 (conda)

```bash
# 1) conda 가상환경 생성 (이름: backend_Camp_LLM)
conda create -n backend_Camp_LLM python=3.10 -y

# 2) 활성화
conda activate backend_Camp_LLM

# 3) 의존성 설치
pip install -r requirements.txt
```

> 다음에 다시 작업할 때는 `conda activate backend_Camp_LLM` 만 실행하면 됩니다.

---

## 2. 실행 방법

터미널을 **3개** 열고 각각 아래 순서대로 실행하세요.
백엔드/프론트엔드를 실행하는 터미널에서는 먼저 `conda activate backend_Camp_LLM` 으로 가상환경을 활성화해야 합니다.

### 2.1 (터미널 1) Ollama 서버 실행

```bash
# Mac / Linux
bash ollama/start.sh

# Windows
ollama\start.bat
```

처음 실행 시 모델(`gemma3:4b`)을 자동으로 받습니다(약 3GB). 이후에는 캐시되어 빠릅니다.

> 이미 Ollama가 실행 중이면 별도 작업 없이 다음 단계로 넘어갑니다.

### 2.2 (터미널 2) 백엔드 실행

```bash
conda activate backend_Camp_LLM

# Mac / Linux
bash backend/start.sh

# Windows
backend\start.bat
```

기본 포트는 **8000** 입니다. 

### 2.3 (터미널 3) 프론트엔드 실행

```bash
conda activate backend_Camp_LLM

# Mac / Linux
bash frontend/start.sh

# Windows
frontend\start.bat
```

브라우저에서 http://localhost:5500/ 접속.

---

## 3. 자주 발생하는 문제

### Q. `ollama: command not found` (Mac/Linux) 또는 `'ollama'은(는) 인식되지 않습니다` (Windows)
Ollama가 설치되지 않았거나 PATH에 없습니다. 1.2 항목으로 돌아가 다시 설치하세요.

### Q. 백엔드에서 `ConnectionError: ... 11434` 가 발생
Ollama 서버가 켜져 있는지 확인하세요. 터미널 1에 `Listening on 127.0.0.1:11434` 가 보여야 합니다.

### Q. 프론트에서 CORS 에러
백엔드(`backend/app.py`)에서 `flask-cors` 가 활성화되어 있어야 합니다.
`pip install -r requirements.txt` 가 정상적으로 끝났는지 확인하세요.

### Q. 답변이 너무 느려요 (CPU 환경)
- 더 작은 모델로 바꿔보세요. `backend/app.py` 의 `OLLAMA_MODEL` 값을 변경합니다.
  - 예: `gemma3:1b`, `qwen2.5:3b`, `llama3.2:3b` 등
- 모델 변경 후에는 터미널에서 `ollama pull <모델명>` 으로 미리 받아주세요.

---

## 4. 프로젝트 구조

```
LLM_System/
├── README.md
├── requirements.txt
├── docs/
│   └── api_spec.md              # API 명세서 
├── ollama/
│   ├── start.sh                 # Ollama 실행 (Mac / Linux)
│   └── start.bat                # Ollama 실행 (Window)
├── backend/
│   ├── app.py                   # 백엔드 (Flask)
│   ├── start.sh 
│   └── start.bat
└── frontend/
    ├── index.html               # 간단한 데모 UI
    ├── start.sh 
    └── start.bat
```
