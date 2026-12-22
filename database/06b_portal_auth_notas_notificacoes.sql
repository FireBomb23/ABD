-- =============================================================================
-- LabCD · Portal & Auth: Notas de Trabalho e Notificações
-- =============================================================================

CREATE TABLE IF NOT EXISTS notas_trabalho (
    id_nota SERIAL PRIMARY KEY,
    id_trabalho INTEGER NOT NULL REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE,
    autor_id INTEGER NOT NULL REFERENCES auth_user(id),
    conteudo TEXT NOT NULL,
    visivel_cliente BOOLEAN DEFAULT FALSE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS notificacoes (
    id_notificacao SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES auth_user(id) ON DELETE CASCADE,
    id_trabalho INTEGER REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE,
    mensagem TEXT NOT NULL,
    lida BOOLEAN DEFAULT FALSE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_notas_trabalho_trabalho ON notas_trabalho(id_trabalho);
CREATE INDEX IF NOT EXISTS idx_notificacoes_user ON notificacoes(user_id);
CREATE INDEX IF NOT EXISTS idx_notificacoes_trabalho ON notificacoes(id_trabalho);
