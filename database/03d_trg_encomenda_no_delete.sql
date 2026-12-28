-- =============================================================================
-- LabCD · Trigger 4: Proteção contra eliminação de encomendas concluídas
-- =============================================================================

CREATE OR REPLACE FUNCTION trg_impedir_apagar_concluida()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.estado = 'Concluída' THEN
        RAISE EXCEPTION 'Não é permitido eliminar a encomenda % porque já se encontra Concluída.', OLD.id_encomenda;
    END IF;
    RETURN OLD;
END;
$$;

DROP TRIGGER IF EXISTS trg_encomenda_no_delete ON encomendas;
CREATE TRIGGER trg_encomenda_no_delete
BEFORE DELETE ON encomendas
FOR EACH ROW
EXECUTE FUNCTION trg_impedir_apagar_concluida();
