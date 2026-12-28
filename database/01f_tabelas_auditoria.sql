-- =============================================================================
-- LabCD · Tabela de auditoria: Histórico de Alterações
-- =============================================================================

CREATE TABLE IF NOT EXISTS historico_alteracoes (
    id_alteracao SERIAL PRIMARY KEY,
    data_alteracao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipo_alteracao VARCHAR(50) NOT NULL,
    descricao TEXT,
    utilizador_responsavel VARCHAR(100),
    id_encomenda INTEGER NOT NULL REFERENCES encomendas(id_encomenda) ON DELETE CASCADE
);
