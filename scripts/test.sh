#!/bin/bash

# Test Script - API Bancária Assíncrona
# Executa testes automatizados com cobertura

set -e

echo "🧪 Executando testes..."

# Verificar virtual environment
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment não encontrado. Execute 'bash scripts/setup.sh' primeiro."
    exit 1
fi

# Ativar venv
source venv/bin/activate

# Executar testes com cobertura
python -m pytest -v --cov=. --cov-report=html:coverage --cov-report=term

echo ""
echo "✅ Testes concluídos!"
echo "📊 Relatório de cobertura gerado em: coverage/index.html"
