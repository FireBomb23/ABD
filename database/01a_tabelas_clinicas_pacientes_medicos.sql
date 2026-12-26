-- =============================================================================
-- LabCD · Tabelas base: Clínicas, Pacientes e Médicos
-- =============================================================================

CREATE TABLE IF NOT EXISTS clinicas (
    id_clinica SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nif VARCHAR(20) UNIQUE NOT NULL,
    morada VARCHAR(200),
    telefone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS pacientes (
    id_paciente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE,
    idade INTEGER,
    genero VARCHAR(20),
    contato VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS medicos (
    id_medico SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100),
    contato VARCHAR(50),
    id_clinica INTEGER NOT NULL REFERENCES clinicas(id_clinica) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_medicos_clinica ON medicos(id_clinica);
