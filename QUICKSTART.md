# ⚡ Início Rápido - API Bancária Assíncrona

## 🎯 Opção 1: Quick Run (Mais Fácil)

### Windows
Duplo-clique em `quick-run.bat` ou execute:
```cmd
quick-run.bat
```

### Linux / Mac
```bash
bash quick-run.sh
```

---

## 🎯 Opção 2: Usando Make (Recomendado)

```bash
# Instalar dependências e setup
make dev

# Executar a API
make run

# Ou: Rodar testes
make test
```

---

## 🎯 Opção 3: Scripts Específicos

### Windows (PowerShell)
```powershell
# Setup inicial (uma única vez)
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1

# Depois, executar a API
powershell -ExecutionPolicy Bypass -File scripts/run.ps1

# Ou: Executar testes
powershell -ExecutionPolicy Bypass -File scripts/test.ps1
```

### Linux / Mac (Bash)
```bash
# Setup inicial (uma única vez)
bash scripts/setup.sh

# Depois, executar a API
bash scripts/run.sh

# Ou: Executar testes
bash scripts/test.sh
```

---

## 🐳 Opção 4: Docker (Mais Isolado)

### Com docker-compose
```bash
docker compose up --build
```

### Com script helper
```bash
# Windows
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 up

# Linux/Mac
bash scripts/docker.sh up
```

---

## ✅ Verificar se Funcionou

Depois de iniciar a API, abra no navegador:
- **API**: http://localhost:8000
- **Documentação (Swagger)**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

---

## 🧪 Rodar Testes

```bash
# Windows
powershell -ExecutionPolicy Bypass -File scripts/test.ps1

# Linux/Mac
bash scripts/test.sh

# Ou com make
make test
```

---

## 📋 Comandos Úteis

### Make
```bash
make help              # Ver todos os comandos
make clean             # Limpar arquivos temporários
make docker-down       # Parar Docker
make docker-clean      # Remover containers/imagens
```

### Docker
```bash
# Windows
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 logs
powershell -ExecutionPolicy Bypass -File scripts/docker.ps1 shell

# Linux/Mac
bash scripts/docker.sh logs
bash scripts/docker.sh shell
```

---

## 🔍 Exemplos de Uso

### Registrar novo usuário
```bash
curl -X POST "http://localhost:8000/register" \
  -H "Content-Type: application/json" \
  -d '{"username":"usuario1","password":"senha123"}'
```

### Login
```bash
curl -X POST "http://localhost:8000/login" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=usuario1&password=senha123&grant_type=password"
```

### Fazer depósito
```bash
curl -X POST "http://localhost:8000/transactions" \
  -H "Authorization: Bearer SEU_TOKEN_AQUI" \
  -H "Content-Type: application/json" \
  -d '{"type":"deposit","amount":100.50,"description":"Depósito inicial"}'
```

---

## ❓ Solução de Problemas

### "Python não encontrado"
- Instale Python 3.9+ em: https://www.python.org/

### "Permission denied" (Linux/Mac)
```bash
chmod +x scripts/*.sh
chmod +x quick-run.sh
```

### "Port 8000 já está em uso"
```bash
# Mudar a porta
export PORT=8001
bash scripts/run.sh

# Ou no Windows
set PORT=8001
python -m uvicorn main:app --reload --port 8001
```

### "ModuleNotFoundError"
```bash
# Reinstalar dependências
pip install -r requirements.txt

# Ou usar os scripts
bash scripts/setup.sh         # Linux/Mac
scripts/setup.ps1             # Windows
```

---

## 📚 Para Saber Mais

Consulte o [README.md](README.md) completo para informações detalhadas sobre:
- Estrutura do projeto
- API endpoints
- Configuração avançada
- Variáveis de ambiente
