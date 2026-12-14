-- =============================================================================
-- LabCD · Trigger 2: Auditoria automática de criação/estado em encomendas
-- =============================================================================

CREATE OR REPLACE FUNCTION trg_auditoria_encomenda()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO historico_alteracoes (tipo_alteracao, descricao, utilizador_responsavel, id_encomenda)
        VALUES ('CRIAÇÃO', 'Encomenda criada com estado: ' || NEW.estado, CURRENT_USER, NEW.id_encomenda);
        RETURN NEW;

    ELSIF (TG_OP = 'UPDATE') THEN
        IF OLD.estado IS DISTINCT FROM NEW.estado THEN
            INSERT INTO historico_alteracoes (tipo_alteracao, descricao, utilizador_responsavel, id_encomenda)
            VALUES (
                'ALTERAÇÃO DE ESTADO',
                'Estado alterado de "' || COALESCE(OLD.estado, 'N/A') || '" para "' || COALESCE(NEW.estado, 'N/A') || '"',
                CURRENT_USER,
                NEW.id_encomenda
            );
        END IF;
        RETURN NEW;
    END IF;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS trg_encomenda_historico ON encomendas;
CREATE TRIGGER trg_encomenda_historico
AFTER INSERT OR UPDATE ON encomendas
FOR EACH ROW
EXECUTE FUNCTION trg_auditoria_encomenda();
