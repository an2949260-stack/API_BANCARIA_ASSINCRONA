#!/bin/bash

# Run Script - API Bancária Assíncrona
# Inicia a API em modo desenvolvimento

set -e

echo "🚀 Iniciando API Bancária Assíncrona..."

# Verificar virtual environment
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment não encontrado. Execute 'bash scripts/setup.sh' primeiro."
    exit 1
fi

# Ativar venv
source venv/bin/activate

# Definir PORT padrão se não estiver definida
PORT=${PORT:-8000}

echo "✓ API rodando em http://localhost:$PORT"
echo "✓ Documentação em http://localhost:$PORT/docs"
echo ""
echo "Pressione Ctrl+C para parar..."

# Iniciar API
python -m uvicorn main:app --reload --host 0.0.0.0 --port $PORT
