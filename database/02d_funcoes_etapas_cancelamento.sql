-- =============================================================================
-- LabCD · Procedimentos: Avanço de Etapas e Cancelamento de Encomendas
-- =============================================================================

-- Procedimento 4: Avançar próxima etapa pendente e recalcular % e estado do trabalho/encomenda
CREATE OR REPLACE PROCEDURE sp_avancar_etapa_trabalho(p_id_trabalho INTEGER)
LANGUAGE plpgsql
AS $$
DECLARE
    v_id_etapa INTEGER;
    v_total INTEGER;
    v_concluidas INTEGER;
    v_perc INTEGER;
    v_id_enc INTEGER;
BEGIN
    SELECT id_etapa INTO v_id_etapa FROM etapas_trabalho
    WHERE id_trabalho = p_id_trabalho AND estado <> 'Concluída'
    ORDER BY ordem ASC LIMIT 1;

    IF v_id_etapa IS NOT NULL THEN
        UPDATE etapas_trabalho
        SET estado = 'Concluída', data_inicio = COALESCE(data_inicio, NOW()), data_fim = NOW()
        WHERE id_etapa = v_id_etapa;
    END IF;

    SELECT COUNT(*), COUNT(*) FILTER (WHERE estado = 'Concluída')
    INTO v_total, v_concluidas
    FROM etapas_trabalho WHERE id_trabalho = p_id_trabalho;

    v_perc := CASE WHEN v_total > 0 THEN ROUND((v_concluidas::NUMERIC / v_total) * 100) ELSE 0 END;

    UPDATE trabalhos
    SET percentagem_conclusao = v_perc,
        estado = CASE WHEN v_perc = 100 THEN 'Concluído' ELSE 'Em Curso' END,
        data_conclusao = CASE WHEN v_perc = 100 THEN CURRENT_DATE ELSE NULL END
    WHERE id_trabalho = p_id_trabalho
    RETURNING id_encomenda INTO v_id_enc;

    IF v_id_enc IS NULL THEN
        RAISE EXCEPTION 'Trabalho % não encontrado.', p_id_trabalho;
    END IF;

    -- Se todos os trabalhos da encomenda estiverem concluídos, concluir a encomenda
    IF NOT EXISTS (SELECT 1 FROM trabalhos WHERE id_encomenda = v_id_enc AND estado <> 'Concluído') THEN
        UPDATE encomendas SET estado = 'Concluída', data_entrega = CURRENT_DATE WHERE id_encomenda = v_id_enc;
    END IF;
END;
$$;

-- Procedimento 5: Cancelar encomenda e respetivos trabalhos
CREATE OR REPLACE PROCEDURE sp_cancelar_encomenda(p_id_encomenda INTEGER, p_motivo TEXT)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE encomendas
    SET estado = 'Cancelada',
        observacoes = COALESCE(observacoes || ' | ', '') || 'Cancelada: ' || p_motivo
    WHERE id_encomenda = p_id_encomenda;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Encomenda % não encontrada.', p_id_encomenda;
    END IF;

    UPDATE trabalhos SET estado = 'Cancelado' WHERE id_encomenda = p_id_encomenda;
END;
$$;
