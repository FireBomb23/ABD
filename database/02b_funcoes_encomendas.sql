-- =============================================================================
-- LabCD · Funções e procedimentos: Encomendas e Criação de Trabalhos
-- =============================================================================

-- Função 2: Contar o número total de trabalhos associados a uma encomenda
CREATE OR REPLACE FUNCTION fn_total_trabalhos_encomenda(p_id_encomenda INTEGER)
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_total INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_total
    FROM trabalhos
    WHERE id_encomenda = p_id_encomenda;

    RETURN v_total;
END;
$$;

-- Procedimento 1: Criar uma nova encomenda completa com etapas iniciais e trabalho inicial
CREATE OR REPLACE PROCEDURE sp_criar_encomenda_completa(
    p_id_medico INTEGER,
    p_id_paciente INTEGER,
    p_data_prevista DATE,
    p_obs TEXT,
    p_info_clinica TEXT,
    p_id_tipo_trabalho INTEGER,
    p_id_cor INTEGER,
    p_desc_trabalho TEXT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_enc_id INTEGER;
    v_trab_id INTEGER;
BEGIN
    INSERT INTO encomendas (data_prevista_entrega, observacoes, informacoes_clinicas, id_medico, id_paciente)
    VALUES (p_data_prevista, p_obs, p_info_clinica, p_id_medico, p_id_paciente)
    RETURNING id_encomenda INTO v_enc_id;

    INSERT INTO etapas_encomendas (designacao, ordem, estado, id_encomenda) VALUES
    ('Receção e Triagem', 1, 'Concluída', v_enc_id),
    ('Produção Laboratorial', 2, 'Em Curso', v_enc_id),
    ('Controlo de Qualidade e Expedição', 3, 'Pendente', v_enc_id);

    INSERT INTO trabalhos (descricao, data_inicio, id_encomenda, id_tipo_trabalho, id_cor)
    VALUES (p_desc_trabalho, CURRENT_DATE, v_enc_id, p_id_tipo_trabalho, p_id_cor)
    RETURNING id_trabalho INTO v_trab_id;

    INSERT INTO etapas_trabalho (designacao, ordem, estado, id_trabalho) VALUES
    ('Digitalização / Modelo', 1, 'Pendente', v_trab_id),
    ('Desenho CAD', 2, 'Pendente', v_trab_id),
    ('Fresagem / Sinterização', 3, 'Pendente', v_trab_id),
    ('Acabamento e Glaze', 4, 'Pendente', v_trab_id);
END;
$$;

-- Procedimento 6: Adicionar um novo trabalho a uma encomenda existente com as 4 etapas iniciais
CREATE OR REPLACE PROCEDURE sp_adicionar_trabalho(
    p_id_encomenda INTEGER,
    p_id_tipo_trabalho INTEGER,
    p_id_cor INTEGER,
    p_material VARCHAR(100),
    p_descricao TEXT,
    INOUT p_id_trabalho INTEGER DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO trabalhos (descricao, material, data_inicio, id_encomenda, id_tipo_trabalho, id_cor)
    VALUES (p_descricao, NULLIF(p_material, ''), CURRENT_DATE, p_id_encomenda, p_id_tipo_trabalho, p_id_cor)
    RETURNING id_trabalho INTO p_id_trabalho;

    INSERT INTO etapas_trabalho (designacao, ordem, estado, id_trabalho) VALUES
    ('Digitalização / Modelo', 1, 'Pendente', p_id_trabalho),
    ('Desenho CAD', 2, 'Pendente', p_id_trabalho),
    ('Fresagem / Sinterização', 3, 'Pendente', p_id_trabalho),
    ('Acabamento e Glaze', 4, 'Pendente', p_id_trabalho);
END;
$$;
