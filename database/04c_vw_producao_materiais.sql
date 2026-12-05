-- =============================================================================
-- LabCD · Vistas 2 e 5: Painel de Produção e Consumo de Materiais
-- =============================================================================

-- Vista 2: Painel de Trabalhos em Curso (com Tipo de Trabalho e Cor)
CREATE OR REPLACE VIEW vw_trabalhos_producao AS
SELECT
    t.id_trabalho,
    t.id_encomenda,
    tt.designacao AS tipo_trabalho,
    t.estado,
    t.percentagem_conclusao,
    co.codigo AS codigo_cor,
    co.escala AS escala_cor,
    t.data_inicio,
    t.data_conclusao
FROM trabalhos t
JOIN tipos_trabalho tt ON t.id_tipo_trabalho = tt.id_tipo_trabalho
LEFT JOIN cores co ON t.id_cor = co.id_cor;

-- Vista 5: Materiais consumidos por trabalho
CREATE OR REPLACE VIEW vw_materiais_por_trabalho AS
SELECT
    tm.id_trabalho,
    m.designacao AS material,
    tm.quantidade,
    m.unidade_medida
FROM trabalhos_materiais tm
JOIN materiais m ON tm.id_material = m.id_material;
