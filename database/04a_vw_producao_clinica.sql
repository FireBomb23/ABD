-- =============================================================================
-- LabCD · Vista 6: Volume de produção agregado por clínica
-- =============================================================================

CREATE OR REPLACE VIEW vw_producao_por_clinica AS
SELECT
    c.nome AS clinica,
    COUNT(DISTINCT e.id_encomenda) AS total_encomendas,
    COUNT(t.id_trabalho) AS total_trabalhos,
    COUNT(t.id_trabalho) FILTER (WHERE t.estado IN ('Concluído', 'Entregue')) AS trabalhos_concluidos
FROM clinicas c
LEFT JOIN medicos m ON c.id_clinica = m.id_clinica
LEFT JOIN encomendas e ON m.id_medico = e.id_medico
LEFT JOIN trabalhos t ON e.id_encomenda = t.id_encomenda
GROUP BY c.nome;
