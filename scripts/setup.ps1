# Setup Script - API Bancária Assíncrona (Windows)
# Execute: powershell -ExecutionPolicy Bypass -File scripts/setup.ps1

Write-Host "🔧 Configurando API Bancária Assíncrona..." -ForegroundColor Cyan

# Verificar Python
$python = Get-Command python -ErrorAction SilentlyContinue
if (-not $python) {
    Write-Host "❌ Python não encontrado. Instale Python 3.9+ e tente novamente." -ForegroundColor Red
    exit 1
}

Write-Host "✓ Python encontrado: $(python --version)" -ForegroundColor Green

# Criar venv se não existir
if (-not (Test-Path "venv")) {
    Write-Host "📦 Criando virtual environment..." -ForegroundColor Yellow
    python -m venv venv
}

# Ativar venv
& .\venv\Scripts\Activate.ps1

# Instalar dependências
Write-Host "📥 Instalando dependências..." -ForegroundColor Yellow
pip install -q -r requirements.txt

Write-Host ""
Write-Host "✅ Setup completo!" -ForegroundColor Green
Write-Host ""
Write-Host "Para iniciar a API:" -ForegroundColor Cyan
Write-Host "  .\venv\Scripts\Activate.ps1"
Write-Host "  python -m uvicorn main:app --reload"
Write-Host ""
Write-Host "Para executar testes:" -ForegroundColor Cyan
Write-Host "  .\venv\Scripts\Activate.ps1"
Write-Host "  python -m pytest"
Write-Host ""
Write-Host "Para usar Docker:" -ForegroundColor Cyan
Write-Host "  docker compose up --build"
