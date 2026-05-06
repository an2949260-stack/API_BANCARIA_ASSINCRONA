#!/bin/bash

# Quick Start Script - API Bancária Assíncrona (Unix)
# Execute: bash quick-run.sh

clear

echo ""
echo "   ======================================"
echo "   API Bancária Assíncrona"
echo "   Quick Start"
echo "   ======================================"
echo ""

# Verificar Python
if ! command -v python3 &> /dev/null; then
    echo "[ERRO] Python não encontrado! Instale Python 3.9+ primeiro."
    read -p "Pressione Enter para sair..."
    exit 1
fi

# Criar venv se necessário
if [ ! -d "venv" ]; then
    echo "[INFO] Criando virtual environment..."
    python3 -m venv venv
fi

# Ativar venv
source venv/bin/activate

# Instalar/atualizar dependências
echo "[INFO] Atualizando/instalando dependências..."
pip install -q -r requirements.txt

# Iniciar API
echo ""
echo "[OK] Iniciando API..."
echo ""
echo "    http://localhost:8000"
echo "    Documentação: http://localhost:8000/docs"
echo ""
echo "    Pressione Ctrl+C para parar"
echo ""

python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
