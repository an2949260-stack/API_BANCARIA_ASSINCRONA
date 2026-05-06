# Test Script - API Bancária Assíncrona (Windows)
# Execute: powershell -ExecutionPolicy Bypass -File scripts/test.ps1

Write-Host "🧪 Executando testes..." -ForegroundColor Cyan

# Verificar virtual environment
if (-not (Test-Path "venv")) {
    Write-Host "❌ Virtual environment não encontrado. Execute 'scripts/setup.ps1' primeiro." -ForegroundColor Red
    exit 1
}

# Ativar venv
& .\venv\Scripts\Activate.ps1

# Executar testes com cobertura
python -m pytest -v --cov=. --cov-report=html:coverage --cov-report=term

Write-Host ""
Write-Host "✅ Testes concluídos!" -ForegroundColor Green
Write-Host "📊 Relatório de cobertura gerado em: coverage/index.html" -ForegroundColor Green
