-- =============================================================================
-- LabCD · Funções e procedimentos: Pacientes e Associação de Dentes FDI
-- =============================================================================

-- Função 1: Calcular automaticamente a idade do paciente com base na data de nascimento
CREATE OR REPLACE FUNCTION fn_calcular_idade(p_data_nasc DATE)
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_data_nasc IS NULL THEN
        RETURN NULL;
    END IF;
    RETURN EXTRACT(YEAR FROM AGE(CURRENT_DATE, p_data_nasc))::INTEGER;
END;
$$;

-- Procedimento 3: Associar array de dentes (números FDI) impedindo repetição no mesmo trabalho/grupo
CREATE OR REPLACE PROCEDURE sp_associar_dentes(
    p_id_grupo INTEGER,
    p_numeros_fdi INTEGER[]
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_fdi INTEGER;
    v_id_dente INTEGER;
    v_id_trabalho INTEGER;
BEGIN
    SELECT id_trabalho INTO v_id_trabalho
    FROM grupos_dentes
    WHERE id_grupo = p_id_grupo;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Grupo de dentes % não encontrado.', p_id_grupo;
    END IF;

    FOREACH v_fdi IN ARRAY p_numeros_fdi LOOP
        SELECT id_dente INTO v_id_dente FROM dentes WHERE numero_fdi = v_fdi;
        IF v_id_dente IS NULL THEN
            RAISE EXCEPTION 'Dente FDI % não encontrado.', v_fdi;
        END IF;

        IF v_id_trabalho IS NOT NULL THEN
            IF EXISTS (
                SELECT 1 FROM grupos_dentes_dentes gdd
                JOIN grupos_dentes gd ON gdd.id_grupo = gd.id_grupo
                WHERE gd.id_trabalho = v_id_trabalho AND gdd.id_dente = v_id_dente
            ) THEN
                RAISE EXCEPTION 'O dente % já está associado a outro grupo neste trabalho.', v_fdi;
            END IF;
        ELSE
            IF EXISTS (
                SELECT 1 FROM grupos_dentes_dentes gdd
                WHERE gdd.id_grupo = p_id_grupo AND gdd.id_dente = v_id_dente
            ) THEN
                RAISE EXCEPTION 'O dente % já está associado a este grupo.', v_fdi;
            END IF;
        END IF;

        INSERT INTO grupos_dentes_dentes (id_grupo, id_dente) VALUES (p_id_grupo, v_id_dente);
    END LOOP;
END;
$$;
