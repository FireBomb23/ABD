-- =============================================================================
-- LabCD · Trigger 1: Atualização automática da idade do paciente
-- =============================================================================

CREATE OR REPLACE FUNCTION trg_atualizar_idade_paciente()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.idade := fn_calcular_idade(NEW.data_nascimento);
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_paciente_idade ON pacientes;
CREATE TRIGGER trg_paciente_idade
BEFORE INSERT OR UPDATE OF data_nascimento ON pacientes
FOR EACH ROW
EXECUTE FUNCTION trg_atualizar_idade_paciente();
