#!/bin/bash

# Setup Script - API Bancária Assíncrona
# Este script configura o ambiente de desenvolvimento

set -e

echo "🔧 Configurando API Bancária Assíncrona..."

# Verificar Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 não encontrado. Instale Python 3.9+ e tente novamente."
    exit 1
fi

echo "✓ Python encontrado: $(python3 --version)"

# Criar venv se não existir
if [ ! -d "venv" ]; then
    echo "📦 Criando virtual environment..."
    python3 -m venv venv
fi

# Ativar venv
source venv/bin/activate

# Instalar dependências
echo "📥 Instalando dependências..."
pip install -q -r requirements.txt

echo ""
echo "✅ Setup completo!"
echo ""
echo "Para iniciar a API:"
echo "  source venv/bin/activate"
echo "  python -m uvicorn main:app --reload"
echo ""
echo "Para executar testes:"
echo "  source venv/bin/activate"
echo "  python -m pytest"
echo ""
echo "Para usar Docker:"
echo "  docker compose up --build"
