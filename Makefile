.PHONY: help install dev test run clean docker-build docker-up docker-down lint format

help:
	@echo "📚 API Bancária Assíncrona - Comandos Disponíveis"
	@echo ""
	@echo "Setup:"
	@echo "  make install      - Instala dependências"
	@echo "  make dev          - Instala dependências + ferramentas de desenvolvimento"
	@echo ""
	@echo "Execução:"
	@echo "  make run          - Inicia a API (http://localhost:8000)"
	@echo "  make docker-up    - Inicia com Docker Compose"
	@echo ""
	@echo "Testes e Qualidade:"
	@echo "  make test         - Executa testes automatizados"
	@echo "  make lint         - Verifica código com pylint"
	@echo "  make format       - Formata código com black"
	@echo ""
	@echo "Limpeza:"
	@echo "  make clean        - Remove arquivos temporários"
	@echo "  make docker-clean - Remove containers e imagens"

install:
	python -m pip install -r requirements.txt

dev: install
	python -m pip install black pylint

run:
	uvicorn main:app --reload --host 0.0.0.0 --port 8000

test:
	python -m pytest -v --cov=. --cov-report=html:coverage

lint:
	python -m pylint main.py auth.py database.py models.py schemas.py

format:
	python -m black main.py auth.py database.py models.py schemas.py tests/

docker-build:
	docker build -t api-bancaria-assincrona .

docker-up:
	docker compose up --build

docker-down:
	docker compose down

docker-clean: docker-down
	docker image rm api-bancaria-assincrona || true
	docker volume ls | grep api | xargs docker volume rm || true

clean:
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	rm -rf .coverage htmlcov/
	rm -f bank.db temp_test.db
