-- =============================================================================
-- LabCD · Trigger 3: Validação de datas de entrega da encomenda
-- =============================================================================

CREATE OR REPLACE FUNCTION trg_validar_datas_encomenda()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_data_base DATE;
BEGIN
    v_data_base := COALESCE(NEW.data_encomenda, CURRENT_TIMESTAMP)::DATE;
    IF NEW.data_prevista_entrega IS NOT NULL AND NEW.data_prevista_entrega < v_data_base THEN
        RAISE EXCEPTION 'A data prevista de entrega (%) não pode ser anterior à data da encomenda (%).',
            NEW.data_prevista_entrega, v_data_base;
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_encomenda_datas ON encomendas;
CREATE TRIGGER trg_encomenda_datas
BEFORE INSERT OR UPDATE OF data_prevista_entrega, data_encomenda ON encomendas
FOR EACH ROW
EXECUTE FUNCTION trg_validar_datas_encomenda();
