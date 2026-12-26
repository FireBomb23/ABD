-- =============================================================================
-- LabCD · Dados iniciais: Tipos de Trabalho
-- =============================================================================

INSERT INTO tipos_trabalho (designacao, descricao)
SELECT v.designacao, v.descricao
FROM (
    VALUES
        ('Coroa Unitária', 'Coroa protética sobre dente natural ou implante'),
        ('Ponte Fixa', 'Prótese parcial fixa de múltiplos elementos'),
        ('Prótese Removível', 'Prótese acrílica ou esquelética')
) AS v(designacao, descricao)
WHERE NOT EXISTS (
    SELECT 1 FROM tipos_trabalho t WHERE t.designacao = v.designacao
);
