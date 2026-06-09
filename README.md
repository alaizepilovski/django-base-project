# 🚀 Django Base Project

Uma base sólida e completa para o desenvolvimento rápido de aplicações Django modernas, escaláveis e prontas para produção.

Este projeto já vem configurado com as melhores práticas e ferramentas essenciais para um início ágil.

## 🛠️ Tecnologias e Funcionalidades

- **Django 6.0**: A versão mais recente do framework.
- **Docker & Docker Compose**: Configuração completa com PostgreSQL, Redis e Celery.
- **Django Rest Framework (DRF)**: Pronto para criação de APIs robustas.
- **Celery & Celery Beat**: Processamento em segundo plano e tarefas agendadas.
- **PostgreSQL 18**: Banco de dados relacional de alta performance (via Docker).
- **Redis**: Broker para o Celery e sistema de cache.
- **Django Axes**: Proteção contra ataques de força bruta.
- **Whitenoise**: Serviço eficiente de arquivos estáticos.
- **Segurança**: Criptografia Fernet e gerenciamento de variáveis com `python-decouple`.
- **Organização Modular**: Estrutura de pastas limpa para escala.

---

## 🚀 Início Rápido

### 1. Clonar o Repositório
```bash
git clone <https://github.com/alaizepilovski/django-base-project.git>
cd django-base-project
```

### 2. Configurar Variáveis de Ambiente
Copie o arquivo de exemplo e ajuste as credenciais:
```bash
cp .env.example .env
```

### 3. Gerar Chaves Secretas
Você precisará de uma `SECRET_KEY` para o Django e uma `FERNET_KEY` para criptografia extra.

**Gerar SECRET_KEY:**
```bash
openssl rand -hex 32
```

**Gerar FERNET_KEY:**
```bash
python -m cryptography.fernet
# OU alternativamente:
python -c "from cryptography.fernet import Fernet; print(Fernet.generate_key().decode())"
```
*Insira as chaves geradas no seu arquivo `.env`.*

### 4. Subir o Ambiente com Docker
```bash
docker compose up -d --build
```

---

## 📂 Estrutura do Projeto

```text
├── app/               # Configurações do projeto (settings, urls, wsgi)
├── apps/              # Seus módulos/apps de negócio
├── core/              # Lógica base do sistema e utilitários
├── src/               # Front-end (Templates, Statics, Media)
├── manage.py          # CLI do Django
├── Dockerfile         # Definição da imagem da aplicação
└── docker-compose.yaml # Orquestração dos serviços (Web, DB, Redis, Celery)
```

---

## ⚙️ Comandos Úteis

### Migrações e Banco de Dados
```bash
docker compose exec web python manage.py migrate
docker compose exec web python manage.py createsuperuser
```

### Logs
```bash
docker compose logs -f web
```

### Limpar Ambiente
```bash
docker compose down -v
```

---

## 📈 Monitoramento (Celery & Flower)
Este boilerplate inclui o **Flower** para monitorar suas tarefas do Celery.
Acesse: `http://localhost:5555`

---

## 🛡️ Segurança
- **Proteção de Login**: O `django-axes` bloqueia IPs após várias tentativas falhas.
- **Arquivos Estáticos**: O `whitenoise` está configurado para servir arquivos com compressão e cache.
- **Variáveis Sensíveis**: Nunca commite o seu arquivo `.env`.

---

## 📄 Licença
Distribuído sob a licença GNU v3. Veja `LICENSE` para mais informações.

