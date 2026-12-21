# Base de Dados PostgreSQL — LabCD

Pacote SQL consolidado, idempotente e validado em PostgreSQL 18 para o sistema LabCD.

## Estrutura dos ficheiros

| Ordem | Ficheiros | Conteúdo |
|---|---|---|
| 1 | `01a`..`01f_tabelas_*.sql` | 17 tabelas base, `grupos_dentes.id_trabalho` e 14 índices |
| 2 | `02a`..`02d_funcoes_*.sql` | Funções (`fn_*`) e procedimentos (`sp_*`) PL/pgSQL |
| 3 | `03a`..`03d_trg_*.sql` | 4 triggers (idade, validação de datas, auditoria, proteção de eliminação) |
| 4 | `04a`..`04d_vw_*.sql` | 6 vistas (`vw_*`) |
| 5 | `05a`..`05d_insercoes_*.sql` | Dados iniciais idempotentes (tipos, materiais, cores, 32 dentes FDI) |
| 6 | `06a`..`06c_portal_auth_*.sql` | `perfil_utilizador`, `notas_trabalho`, `notificacoes`, `solicitacoes_trabalho`, `mensagens_portal`, OMD, contactos, newsletter, recuperação (`auth_user`) |
| — | `00_executar_base_psql.sql` | Meta-script `psql` para instalar `01a` a `05d` |
| — | `00_executar_completo_psql.sql` | Meta-script `psql` para instalar `01a` a `06c` |
| — | `setup_db.py` | CLI Python (`psycopg`) para criar BD, aplicar os 25 SQLs e correr testes |
| — | `tests/test_database.sql` | Suite de testes `T1`–`T15` dentro de `BEGIN ... ROLLBACK` |

## Opção 1: Executar com Python (`setup_db.py`)

Requer `psycopg` (incluído em `backend/requirements.txt`).

```powershell
# Apenas esquema base (antes de ligar o Django) + testes T1-T13
python database/setup_db.py --host localhost --port 5432 --user postgres --password SUA_PASSWORD --db labcd --create-db --verify
```

Também pode ler credenciais de um `.env` com `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_HOST` e `POSTGRES_PORT`:

```powershell
python database/setup_db.py --env-file backend/.env --create-db --verify
```

Quando a tabela `auth_user` ainda não existir, o script aplica `01`–`05` e avisa que `06_tabelas_django_auth.sql` ficou pendente.

## Opção 2: Executar com `psql` ou pgAdmin

### Via `psql`

```powershell
# Sem Django auth (fase inicial):
psql -U postgres -h localhost -p 5432 -d labcd -f database/00_executar_base_psql.sql

# Completo (depois de correr migrate no Django):
psql -U postgres -h localhost -p 5432 -d labcd -f database/00_executar_completo_psql.sql

# Testes (opcional, faz ROLLBACK no fim):
psql -U postgres -h localhost -p 5432 -d labcd -f database/tests/test_database.sql
```

### Via pgAdmin Query Tool

Abra e execute os ficheiros na ordem exata de `01_tabelas.sql` até `05_insercoes.sql` (e `06_tabelas_django_auth.sql` apenas após `python manage.py migrate`).

## Ligar quando o projeto Django estiver pronto

1. Configure o `.env` do Django para PostgreSQL (`POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_HOST`, `POSTGRES_PORT`).
2. Crie a tabela `auth_user` com as migrações do Django:
   ```powershell
   python manage.py migrate
   ```
3. Reexecute o `setup_db.py` para aplicar `06_tabelas_django_auth.sql` e validar tudo (`T1`–`T15`):
   ```powershell
   python database/setup_db.py --host localhost --port 5432 --user postgres --password SUA_PASSWORD --db labcd --verify
   ```
