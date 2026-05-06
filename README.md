# API Bancária Assíncrona com FastAPI

API RESTful assíncrona para gerenciamento de contas correntes, transações de depósito e saque, e exibição de extrato.

## 🎯 Funcionalidades

- Cadastro de usuário e conta
- Autenticação JWT
- Registro de transações (depósito e saque)
- Validação de saldo para saques
- Exibição de extrato com total de depósitos e saques
- Documentação OpenAPI automática

## 🚀 Início Rápido

### Com Make (recomendado)

```bash
# Setup inicial
make dev

# Executar a API
make run

# Rodar testes
make test

# Usando Docker
make docker-up
```

### Com Scripts

#### Windows (PowerShell)

```powershell
# Setup
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1

# Executar
powershell -ExecutionPolicy Bypass -File scripts/run.ps1

# Testes
powershell -ExecutionPolicy Bypass -File scripts/test.ps1

# Docker
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 up
```

#### Linux/Mac (Bash)

```bash
# Setup
bash scripts/setup.sh

# Executar
bash scripts/run.sh

# Testes
bash scripts/test.sh

# Docker
bash scripts/docker.sh up
```

### Manual

1. Instale as dependências:

```bash
python -m pip install -r requirements.txt
```

2. Inicie a aplicação:

```bash
uvicorn main:app --reload
```

3. Acesse a documentação interativa em:

```text
http://127.0.0.1:8000/docs
```

## 🧪 Testes

Instale as dependências de teste e execute:

```bash
python -m pip install -r requirements.txt
pytest
```

## 🐳 Docker

### Com Make

```bash
make docker-up      # Inicia
make docker-down    # Para
make docker-clean   # Limpa tudo
```

### Com Docker Compose

```bash
# Build da imagem
docker build -t api-bancaria-assincrona .

# Executar com Docker Compose
docker compose up --build

# Em segundo plano
docker compose up -d
```

### Com Script

```bash
# Windows
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 up

# Linux/Mac
bash scripts/docker.sh up
```

## 📁 Estrutura de Diretórios

```
.
├── main.py              # Aplicação FastAPI
├── auth.py              # Autenticação JWT
├── database.py          # Configuração de BD
├── models.py            # Modelos SQLModel
├── schemas.py           # Validações Pydantic
├── requirements.txt     # Dependências
├── Dockerfile           # Containerização
├── docker-compose.yml   # Orquestração
├── Makefile             # Automação
├── .env.example         # Exemplo de variáveis
├── scripts/
│   ├── setup.sh         # Setup (Unix)
│   ├── setup.ps1        # Setup (Windows)
│   ├── run.sh           # Executar (Unix)
│   ├── run.ps1          # Executar (Windows)
│   ├── test.sh          # Testes (Unix)
│   ├── test.ps1         # Testes (Windows)
│   ├── docker.sh        # Docker Helper (Unix)
│   └── docker.ps1       # Docker Helper (Windows)
└── tests/
    └── test_main.py     # Testes automatizados
```

## 📊 Comandos Make Disponíveis

```bash
make help          # Mostra todos os comandos
make install       # Instala dependências
make dev           # Instala com ferramentas de desenvolvimento
make run           # Inicia a API
make test          # Executa testes com cobertura
make lint          # Verifica código
make format        # Formata código
make docker-up     # Inicia Docker Compose
make docker-down   # Para Docker Compose
make clean         # Remove arquivos temporários
make docker-clean  # Limpa containers e imagens
```

## 🔧 Scripts Bash (Unix/Linux/Mac)

```bash
# Setup
bash scripts/setup.sh

# Executar
bash scripts/run.sh

# Testes
bash scripts/test.sh

# Docker
bash scripts/docker.sh up      # Iniciar
bash scripts/docker.sh down    # Parar
bash scripts/docker.sh logs    # Ver logs
bash scripts/docker.sh shell   # Shell no container
bash scripts/docker.sh rebuild # Reconstruir
bash scripts/docker.sh clean   # Limpar
```

## 🔧 Scripts PowerShell (Windows)

```powershell
# Setup
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1

# Executar
powershell -ExecutionPolicy Bypass -File scripts/run.ps1

# Testes
powershell -ExecutionPolicy Bypass -File scripts/test.ps1

# Docker
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 up      # Iniciar
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 down    # Parar
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 logs    # Ver logs
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 shell   # Shell
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 rebuild # Reconstruir
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 clean   # Limpar
```

## 📝 Configuração

Copie `.env.example` para `.env` e configure:

```bash
cp .env.example .env
```

Variáveis importantes:
- `DATABASE_URL` - URL da conexão com o banco
- `SECRET_KEY` - Chave secreta para JWT
- `ACCESS_TOKEN_EXPIRE_MINUTES` - Tempo de expiração do token

## 📚 API Endpoints

### Autenticação

- `POST /register` - Registra novo usuário
- `POST /login` - Faz login

### Contas

- `GET /accounts/me` - Obtém dados da conta
- `GET /accounts/me/statement` - Obtém extrato

### Transações

- `POST /transactions` - Cria transação (depósito/saque)

## 🔐 Segurança

- Senhas hasheadas com PBKDF2-SHA256
- Autenticação JWT Bearer Token
- Validação de entrada com Pydantic
- Suporte a SQL Injection prevention com SQLAlchemy ORM

## 📈 Próximos Passos

- [ ] Adicionar documentação Swagger mais riqueza

- [ ] Implementar paginação nos extratos
- [ ] Adicionar limite de taxa (rate limiting)
- [ ] Implementar logs estruturados
- [ ] Adicionar métricas com Prometheus
- [ ] Configurar CI/CD (GitHub Actions, GitLab CI)
- [ ] Adicionar validações de negócio mais complexas
