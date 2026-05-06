#!/bin/bash

# Docker Helper Script - API Bancária Assíncrona
# Facilita comandos comuns do Docker Compose

set -e

usage() {
    echo "Docker Helper - API Bancária Assíncrona"
    echo ""
    echo "Uso: bash scripts/docker.sh [comando]"
    echo ""
    echo "Comandos:"
    echo "  up       - Inicia os containers"
    echo "  down     - Para os containers"
    echo "  logs     - Mostra logs"
    echo "  shell    - Abre shell dentro do container"
    echo "  clean    - Remove containers, volumes e imagens"
    echo "  rebuild  - Reconstrói a imagem"
    echo ""
}

if [ $# -eq 0 ]; then
    usage
    exit 1
fi

case "$1" in
    up)
        echo "🚀 Iniciando containers..."
        docker compose up --build
        ;;
    down)
        echo "🛑 Parando containers..."
        docker compose down
        ;;
    logs)
        echo "📋 Mostrando logs..."
        docker compose logs -f
        ;;
    shell)
        echo "🐚 Abrindo shell no container..."
        docker compose exec api bash
        ;;
    rebuild)
        echo "🔨 Reconstruindo imagem..."
        docker compose build --no-cache
        ;;
    clean)
        echo "🧹 Limpando recursos do Docker..."
        docker compose down -v
        docker image rm api-bancaria-assincrona || true
        echo "✅ Limpeza concluída"
        ;;
    *)
        echo "❌ Comando desconhecido: $1"
        usage
        exit 1
        ;;
esac
