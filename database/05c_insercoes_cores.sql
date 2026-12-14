-- =============================================================================
-- LabCD · Dados iniciais: Cores
-- =============================================================================

INSERT INTO cores (codigo, designacao, escala)
SELECT v.codigo, v.designacao, v.escala
FROM (
    VALUES
        ('A1', 'Branco natural claro', 'VITA Classical'),
        ('A2', 'Tom médio natural', 'VITA Classical'),
        ('B1', 'Extra claro', 'VITA Classical')
) AS v(codigo, designacao, escala)
WHERE NOT EXISTS (
    SELECT 1 FROM cores c WHERE c.codigo = v.codigo AND c.escala = v.escala
);
