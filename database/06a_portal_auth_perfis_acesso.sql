-- =============================================================================
-- LabCD · Portal & Auth: Perfis, Acessos OMD, Contactos, Newsletter e Recuperação
-- =============================================================================

-- 1. Perfil de utilizador associado à tabela auth_user do Django
CREATE TABLE IF NOT EXISTS perfil_utilizador (
    id_perfil SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES auth_user(id) ON DELETE CASCADE,
    tipo_utilizador VARCHAR(20) NOT NULL CHECK (tipo_utilizador IN ('ADMIN', 'COLABORADOR', 'CLIENTE')),
    is_rececionista BOOLEAN DEFAULT FALSE,
    id_clinica INTEGER REFERENCES clinicas(id_clinica) ON DELETE SET NULL,
    id_medico INTEGER REFERENCES medicos(id_medico) ON DELETE SET NULL
);

-- 2. Campos adicionais em trabalhos e etapas para fluxo de trabalho
ALTER TABLE trabalhos ADD COLUMN IF NOT EXISTS aceite BOOLEAN DEFAULT FALSE;
ALTER TABLE trabalhos ADD COLUMN IF NOT EXISTS data_limite DATE;
ALTER TABLE trabalhos ADD COLUMN IF NOT EXISTS motivo_standby TEXT;
ALTER TABLE trabalhos ADD COLUMN IF NOT EXISTS colaborador_atual_id INTEGER REFERENCES auth_user(id);

ALTER TABLE etapas_trabalho ADD COLUMN IF NOT EXISTS colaborador_id INTEGER REFERENCES auth_user(id);

-- 3. Estado e configurações de portal das clínicas
CREATE TABLE IF NOT EXISTS clinicas_config_portal (
    id_clinica INTEGER PRIMARY KEY REFERENCES clinicas(id_clinica) ON DELETE CASCADE,
    ativa BOOLEAN DEFAULT TRUE NOT NULL,
    validada BOOLEAN DEFAULT TRUE NOT NULL,
    faturacao VARCHAR(80) DEFAULT 'Mensal' NOT NULL
);

-- 4. Credenciais OMD + PIN dos médicos para login rápido
CREATE TABLE IF NOT EXISTS medicos_acesso_omd (
    id_acesso SERIAL PRIMARY KEY,
    id_medico INTEGER UNIQUE NOT NULL REFERENCES medicos(id_medico) ON DELETE CASCADE,
    numero_ordem VARCHAR(40) UNIQUE NOT NULL,
    pin VARCHAR(128) NOT NULL,
    ativo BOOLEAN DEFAULT TRUE NOT NULL
);

-- 5. Formulário de contacto público
CREATE TABLE IF NOT EXISTS contactos_publicos (
    id_contacto SERIAL PRIMARY KEY,
    nome VARCHAR(160) NOT NULL,
    email VARCHAR(254) NOT NULL,
    assunto VARCHAR(120) DEFAULT 'Outro' NOT NULL,
    mensagem TEXT NOT NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- 6. Subscrições de newsletter
CREATE TABLE IF NOT EXISTS newsletter_subscricoes (
    id_subscricao SERIAL PRIMARY KEY,
    email VARCHAR(254) UNIQUE NOT NULL,
    consentimento BOOLEAN DEFAULT TRUE NOT NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- 7. Códigos de recuperação de palavra-passe
CREATE TABLE IF NOT EXISTS codigos_recuperacao_password (
    id_codigo SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES auth_user(id) ON DELETE CASCADE,
    code_hash VARCHAR(64) NOT NULL,
    expira_em TIMESTAMP WITH TIME ZONE NOT NULL,
    usado BOOLEAN DEFAULT FALSE NOT NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- 8. Índices de apoio a perfis e recuperação
CREATE INDEX IF NOT EXISTS idx_perfil_utilizador_clinica ON perfil_utilizador(id_clinica);
CREATE INDEX IF NOT EXISTS idx_perfil_utilizador_medico ON perfil_utilizador(id_medico);
CREATE INDEX IF NOT EXISTS idx_trabalhos_colaborador_atual ON trabalhos(colaborador_atual_id);
CREATE INDEX IF NOT EXISTS idx_etapas_trabalho_colaborador ON etapas_trabalho(colaborador_id);
CREATE INDEX IF NOT EXISTS idx_codigos_recuperacao_user ON codigos_recuperacao_password(user_id);
