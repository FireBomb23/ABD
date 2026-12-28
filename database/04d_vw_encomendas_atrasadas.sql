-- =============================================================================
-- LabCD · Vista 3: Encomendas atrasadas em aberto
-- =============================================================================

CREATE OR REPLACE VIEW vw_encomendas_atrasadas AS
SELECT
    e.id_encomenda,
    e.data_encomenda,
    e.data_prevista_entrega,
    e.estado,
    (CURRENT_DATE - e.data_prevista_entrega) AS dias_atraso,
    p.nome AS paciente,
    m.nome AS medico
FROM encomendas e
JOIN pacientes p ON e.id_paciente = p.id_paciente
JOIN medicos m ON e.id_medico = m.id_medico
WHERE e.data_prevista_entrega < CURRENT_DATE
  AND e.estado NOT IN ('Concluída', 'Cancelada');
