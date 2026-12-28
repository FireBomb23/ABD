-- =============================================================================
-- LabCD · Portal & Auth: Solicitações Pós-Entrega e Mensagens do Portal
-- =============================================================================

CREATE TABLE IF NOT EXISTS solicitacoes_trabalho (
    id_solicitacao SERIAL PRIMARY KEY,
    id_trabalho INTEGER NOT NULL REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE,
    id_medico INTEGER NOT NULL REFERENCES medicos(id_medico) ON DELETE RESTRICT,
    tipo VARCHAR(40) NOT NULL CHECK (tipo IN ('conserto', 'reabertura', 'cancelamento')),
    estado VARCHAR(40) DEFAULT 'pendente' NOT NULL CHECK (estado IN ('pendente', 'aceite', 'recusada')),
    motivo TEXT NOT NULL,
    termo_aceite_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    termo_versao VARCHAR(40) DEFAULT '2026.1' NOT NULL,
    decidido_por_id INTEGER REFERENCES auth_user(id) ON DELETE SET NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS mensagens_portal (
    id_mensagem SERIAL PRIMARY KEY,
    autor_id INTEGER NOT NULL REFERENCES auth_user(id) ON DELETE CASCADE,
    autor_nome VARCHAR(160) NOT NULL,
    texto TEXT NOT NULL,
    id_trabalho INTEGER REFERENCES trabalhos(id_trabalho) ON DELETE SET NULL,
    id_clinica INTEGER REFERENCES clinicas(id_clinica) ON DELETE SET NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_solicitacoes_trabalho ON solicitacoes_trabalho(id_trabalho);
CREATE INDEX IF NOT EXISTS idx_mensagens_portal_clinica ON mensagens_portal(id_clinica);
CREATE INDEX IF NOT EXISTS idx_mensagens_portal_trabalho ON mensagens_portal(id_trabalho);
