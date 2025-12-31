# Whaticket Backend - Railway Deploy

## Passo a Passo

### 1. No Railway, crie um novo projeto

### 2. Adicione PostgreSQL
- Clique em **New** → **Database** → **PostgreSQL**
- Anote que as variáveis serão: `PGHOST`, `PGPORT`, `PGUSER`, `PGPASSWORD`, `PGDATABASE`

### 3. Adicione Redis
- Clique em **New** → **Database** → **Redis**
- Anote que a variável será: `REDIS_URL`

### 4. Conecte este repositório
- Clique em **New** → **GitHub Repo**
- Selecione este repositório

### 5. Configure as variáveis de ambiente
Vá em **Variables** e adicione:

```
NODE_ENV=production
BACKEND_URL=https://[seu-servico].up.railway.app
FRONTEND_URL=https://[seu-frontend].up.railway.app
PORT=8081
PROXY_PORT=8081

DB_HOST=${{Postgres.PGHOST}}
DB_DIALECT=postgres
DB_PORT=${{Postgres.PGPORT}}
DB_USER=${{Postgres.PGUSER}}
DB_PASS=${{Postgres.PGPASSWORD}}
DB_NAME=${{Postgres.PGDATABASE}}

REDIS_URI=${{Redis.REDIS_URL}}
REDIS_OPT_LIMITER_MAX=1
REDIS_OPT_LIMITER_DURATION=3000

MASTER_KEY=SuaSenhaMasterSegura
JWT_SECRET=ChaveJWTSegura123456
JWT_REFRESH_SECRET=ChaveRefreshSegura789

COMPANY_TOKEN=whaticket
VERIFY_TOKEN=whaticket
TIMEOUT_TO_IMPORT_MESSAGE=1000
```

### 6. Deploy!
O Railway vai buildar e rodar automaticamente.

### 7. Rode as migrations
No terminal do Railway (aba **Shell**):
```bash
npx sequelize db:migrate
```

## Credenciais padrão
- Login: admin@admin.com
- Senha: adminpro

## Depois do deploy
Copie a URL gerada (ex: `https://whaticket-backend-xxx.up.railway.app`) e use no frontend.
