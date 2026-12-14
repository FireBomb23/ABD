-- =============================================================================
-- LabCD · Funções e procedimentos: Produção e Progresso de Trabalhos
-- =============================================================================

-- Função 3: Listar dentes associados a um trabalho (notação FDI)
CREATE OR REPLACE FUNCTION fn_dentes_do_trabalho(p_id_trabalho INTEGER)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    v_lista TEXT;
BEGIN
    SELECT STRING_AGG(d.numero_fdi::TEXT, ', ' ORDER BY d.numero_fdi) INTO v_lista
    FROM grupos_dentes_dentes gdd
    JOIN grupos_dentes gd ON gdd.id_grupo = gd.id_grupo
    JOIN dentes d ON gdd.id_dente = d.id_dente
    WHERE gd.id_trabalho = p_id_trabalho;

    RETURN COALESCE(v_lista, 'Sem dentes associados');
END;
$$;

-- Procedimento 2: Atualizar o progresso de um trabalho e concluir se atingir 100%
CREATE OR REPLACE PROCEDURE sp_atualizar_progresso_trabalho(
    p_id_trabalho INTEGER,
    p_percentagem INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE trabalhos
    SET percentagem_conclusao = p_percentagem,
        estado = CASE WHEN p_percentagem = 100 THEN 'Concluído' ELSE 'Em Curso' END,
        data_conclusao = CASE WHEN p_percentagem = 100 THEN CURRENT_DATE ELSE NULL END
    WHERE id_trabalho = p_id_trabalho;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Trabalho % não encontrado.', p_id_trabalho;
    END IF;
END;
$$;
