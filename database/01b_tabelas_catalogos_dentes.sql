-- =============================================================================
-- LabCD · Tabelas base: Catálogos (Tipos, Materiais, Cores e Dentes FDI)
-- =============================================================================

CREATE TABLE IF NOT EXISTS tipos_trabalho (
    id_tipo_trabalho SERIAL PRIMARY KEY,
    designacao VARCHAR(100) NOT NULL,
    descricao TEXT
);

CREATE TABLE IF NOT EXISTS materiais (
    id_material SERIAL PRIMARY KEY,
    designacao VARCHAR(100) NOT NULL,
    unidade_medida VARCHAR(20),
    lote VARCHAR(50),
    descricao TEXT
);

CREATE TABLE IF NOT EXISTS cores (
    id_cor SERIAL PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL,
    designacao VARCHAR(100),
    escala VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS dentes (
    id_dente SERIAL PRIMARY KEY,
    numero_fdi INTEGER UNIQUE NOT NULL,
    designacao VARCHAR(100)
);
