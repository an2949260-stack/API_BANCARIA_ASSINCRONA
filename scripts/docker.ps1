# Docker Helper Script - API Bancária Assíncrona (Windows)
# Execute: powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 [comando]

param(
    [string]$Command
)

function Show-Usage {
    Write-Host "Docker Helper - API Bancária Assíncrona" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Uso: scripts/docker.ps1 [comando]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Comandos:" -ForegroundColor Cyan
    Write-Host "  up       - Inicia os containers"
    Write-Host "  down     - Para os containers"
    Write-Host "  logs     - Mostra logs"
    Write-Host "  shell    - Abre shell dentro do container"
    Write-Host "  clean    - Remove containers, volumes e imagens"
    Write-Host "  rebuild  - Reconstrói a imagem"
    Write-Host ""
}

if ([string]::IsNullOrEmpty($Command)) {
    Show-Usage
    exit 1
}

switch ($Command) {
    "up" {
        Write-Host "🚀 Iniciando containers..." -ForegroundColor Green
        docker compose up --build
    }
    "down" {
        Write-Host "🛑 Parando containers..." -ForegroundColor Yellow
        docker compose down
    }
    "logs" {
        Write-Host "📋 Mostrando logs..." -ForegroundColor Cyan
        docker compose logs -f
    }
    "shell" {
        Write-Host "🐚 Abrindo shell no container..." -ForegroundColor Cyan
        docker compose exec api bash
    }
    "rebuild" {
        Write-Host "🔨 Reconstruindo imagem..." -ForegroundColor Yellow
        docker compose build --no-cache
    }
    "clean" {
        Write-Host "🧹 Limpando recursos do Docker..." -ForegroundColor Yellow
        docker compose down -v
        docker image rm api-bancaria-assincrona -ErrorAction SilentlyContinue | Out-Null
        Write-Host "✅ Limpeza concluída" -ForegroundColor Green
    }
    default {
        Write-Host "❌ Comando desconhecido: $Command" -ForegroundColor Red
        Show-Usage
        exit 1
    }
}
