# Run Script - API Bancária Assíncrona (Windows)
# Execute: powershell -ExecutionPolicy Bypass -File scripts/run.ps1

Write-Host "🚀 Iniciando API Bancária Assíncrona..." -ForegroundColor Cyan

# Verificar virtual environment
if (-not (Test-Path "venv")) {
    Write-Host "❌ Virtual environment não encontrado. Execute 'scripts/setup.ps1' primeiro." -ForegroundColor Red
    exit 1
}

# Ativar venv
& .\venv\Scripts\Activate.ps1

# Definir PORT padrão se não estiver definida
$port = $env:PORT ?? 8000

Write-Host "✓ API rodando em http://localhost:$port" -ForegroundColor Green
Write-Host "✓ Documentação em http://localhost:$port/docs" -ForegroundColor Green
Write-Host ""
Write-Host "Pressione Ctrl+C para parar..."
Write-Host ""

# Iniciar API
python -m uvicorn main:app --reload --host 0.0.0.0 --port $port
