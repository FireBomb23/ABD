-- =============================================================================
-- LabCD · Tabelas associativas: Grupos de Dentes e Associação a Trabalhos
-- =============================================================================

CREATE TABLE IF NOT EXISTS grupos_dentes (
    id_grupo SERIAL PRIMARY KEY,
    designacao VARCHAR(100) NOT NULL,
    observacoes TEXT,
    id_material INTEGER REFERENCES materiais(id_material),
    id_cor INTEGER REFERENCES cores(id_cor),
    id_trabalho INTEGER REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE
);

-- Associação direta de grupos de dentes ao trabalho (necessária para sp_associar_dentes / fn_dentes_do_trabalho)
ALTER TABLE grupos_dentes
    ADD COLUMN IF NOT EXISTS id_trabalho INTEGER REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE;

CREATE TABLE IF NOT EXISTS grupos_dentes_dentes (
    id_grupo_dente SERIAL PRIMARY KEY,
    id_grupo INTEGER NOT NULL REFERENCES grupos_dentes(id_grupo) ON DELETE CASCADE,
    id_dente INTEGER NOT NULL REFERENCES dentes(id_dente) ON DELETE CASCADE,
    UNIQUE (id_grupo, id_dente)
);

CREATE INDEX IF NOT EXISTS idx_grupos_dentes_trabalho ON grupos_dentes(id_trabalho);
