-- =============================================================================
-- LabCD · Vistas 1 e 4: Detalhe e Resumo de Encomendas
-- =============================================================================

-- Vista 1: Resumo completo das Encomendas (com Médico, Clínica e Paciente)
CREATE OR REPLACE VIEW vw_encomendas_detalhe AS
SELECT
    e.id_encomenda,
    e.data_encomenda,
    e.data_prevista_entrega,
    e.data_entrega,
    e.estado,
    p.nome AS nome_paciente,
    m.nome AS nome_medico,
    c.nome AS nome_clinica
FROM encomendas e
JOIN pacientes p ON e.id_paciente = p.id_paciente
JOIN medicos m ON e.id_medico = m.id_medico
JOIN clinicas c ON m.id_clinica = c.id_clinica;

-- Vista 4: Resumo de trabalhos e progresso médio por encomenda
CREATE OR REPLACE VIEW vw_encomendas_resumo AS
SELECT
    e.id_encomenda,
    e.estado,
    COUNT(t.id_trabalho) AS total_trabalhos,
    COALESCE(ROUND(AVG(t.percentagem_conclusao)), 0) AS progresso_medio,
    e.data_encomenda,
    e.data_prevista_entrega,
    p.nome AS paciente,
    m.nome AS medico,
    c.nome AS clinica,
    COALESCE(ROUND(AVG(t.percentagem_conclusao)), 0) AS percentagem_conclusao,
    (e.data_prevista_entrega < CURRENT_DATE AND e.estado NOT IN ('Concluída', 'Cancelada')) AS em_atraso
FROM encomendas e
JOIN pacientes p ON e.id_paciente = p.id_paciente
JOIN medicos m ON e.id_medico = m.id_medico
JOIN clinicas c ON m.id_clinica = c.id_clinica
LEFT JOIN trabalhos t ON e.id_encomenda = t.id_encomenda
GROUP BY e.id_encomenda, e.estado, e.data_encomenda, e.data_prevista_entrega, p.nome, m.nome, c.nome;
