-- =============================================================================
-- LabCD · Dados iniciais: Materiais
-- =============================================================================

INSERT INTO materiais (designacao, unidade_medida, lote, descricao)
SELECT v.designacao, v.unidade_medida, v.lote, v.descricao
FROM (
    VALUES
        ('Zircónia Translúcida', 'gramas', 'LOTE-ZR-2026', 'Bloco de zircónia multicamada'),
        ('Dissilicato de Lítio', 'unidades', 'LOTE-DL-2026', 'Pastilha cerâmica prensada')
) AS v(designacao, unidade_medida, lote, descricao)
WHERE NOT EXISTS (
    SELECT 1 FROM materiais m WHERE m.designacao = v.designacao AND m.lote = v.lote
);
