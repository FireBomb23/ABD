-- =============================================================================
-- LabCD · Tabelas de produção e média: Materiais por Trabalho, Ficheiros e Fotos
-- =============================================================================

CREATE TABLE IF NOT EXISTS trabalhos_materiais (
    id_trabalho_material SERIAL PRIMARY KEY,
    quantidade NUMERIC(10,2) NOT NULL,
    observacoes TEXT,
    id_trabalho INTEGER NOT NULL REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE,
    id_material INTEGER NOT NULL REFERENCES materiais(id_material) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS ficheiros (
    id_ficheiro SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    formato VARCHAR(20),
    caminho TEXT NOT NULL,
    id_trabalho INTEGER NOT NULL REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS fotografias (
    id_fotografia SERIAL PRIMARY KEY,
    caminho TEXT NOT NULL,
    data_upload TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    id_trabalho INTEGER NOT NULL REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_trabalhos_materiais_trabalho ON trabalhos_materiais(id_trabalho);
