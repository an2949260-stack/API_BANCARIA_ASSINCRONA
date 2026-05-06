@echo off
REM Quick Start Script - API Bancária Assíncrona (Windows)
REM Execute: quick-run.bat

cls
echo.
echo    ======================================
echo    API Bancária Assíncrona
echo    Quick Start
echo    ======================================
echo.

REM Verificar Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERRO] Python nao encontrado! Instale Python 3.9+ primeiro.
    pause
    exit /b 1
)

REM Criar venv se necessário
if not exist "venv" (
    echo [INFO] Criando virtual environment...
    python -m venv venv
)

REM Ativar venv
call venv\Scripts\activate.bat

REM Instalar/atualizar dependências
echo [INFO] Atualizando/instalando dependências...
pip install -q -r requirements.txt

REM Iniciar API
echo.
echo [OK] Iniciando API...
echo.
echo    http://localhost:8000
echo    Documentacao: http://localhost:8000/docs
echo.
echo    Pressione Ctrl+C para parar
echo.

python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000

pause
