-- =============================================================================
-- LabCD · Tabelas nucleares: Encomendas, Trabalhos e Etapas
-- =============================================================================

CREATE TABLE IF NOT EXISTS encomendas (
    id_encomenda SERIAL PRIMARY KEY,
    data_encomenda TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_entrega DATE,
    data_prevista_entrega DATE,
    estado VARCHAR(50) DEFAULT 'Pendente',
    observacoes TEXT,
    informacoes_clinicas TEXT,
    id_medico INTEGER NOT NULL REFERENCES medicos(id_medico),
    id_paciente INTEGER NOT NULL REFERENCES pacientes(id_paciente)
);

CREATE TABLE IF NOT EXISTS trabalhos (
    id_trabalho SERIAL PRIMARY KEY,
    descricao TEXT,
    material VARCHAR(100),
    estado VARCHAR(50) DEFAULT 'Em Curso',
    percentagem_conclusao INTEGER DEFAULT 0 CHECK (percentagem_conclusao BETWEEN 0 AND 100),
    data_inicio DATE,
    data_conclusao DATE,
    notas_adicionais TEXT,
    id_encomenda INTEGER NOT NULL REFERENCES encomendas(id_encomenda) ON DELETE CASCADE,
    id_tipo_trabalho INTEGER NOT NULL REFERENCES tipos_trabalho(id_tipo_trabalho),
    id_cor INTEGER REFERENCES cores(id_cor)
);

CREATE TABLE IF NOT EXISTS etapas_encomendas (
    id_etapa SERIAL PRIMARY KEY,
    designacao VARCHAR(100) NOT NULL,
    ordem INTEGER NOT NULL,
    estado VARCHAR(50) DEFAULT 'Pendente',
    data_inicio TIMESTAMP,
    data_fim TIMESTAMP,
    id_encomenda INTEGER NOT NULL REFERENCES encomendas(id_encomenda) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS etapas_trabalho (
    id_etapa SERIAL PRIMARY KEY,
    designacao VARCHAR(100) NOT NULL,
    ordem INTEGER NOT NULL,
    estado VARCHAR(50) DEFAULT 'Pendente',
    data_inicio TIMESTAMP,
    data_fim TIMESTAMP,
    id_trabalho INTEGER NOT NULL REFERENCES trabalhos(id_trabalho) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_encomendas_medico ON encomendas(id_medico);
CREATE INDEX IF NOT EXISTS idx_encomendas_paciente ON encomendas(id_paciente);
CREATE INDEX IF NOT EXISTS idx_encomendas_estado ON encomendas(estado);
CREATE INDEX IF NOT EXISTS idx_trabalhos_encomenda ON trabalhos(id_encomenda);
CREATE INDEX IF NOT EXISTS idx_trabalhos_tipo ON trabalhos(id_tipo_trabalho);
CREATE INDEX IF NOT EXISTS idx_trabalhos_estado ON trabalhos(estado);
