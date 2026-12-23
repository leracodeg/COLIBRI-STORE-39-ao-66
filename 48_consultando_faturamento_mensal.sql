
-- PROJETO: COLIBRI STORE
-- ETAPA 48: CONSULTANDO FATURAMENTO MENSAL

SELECT
    DATE_TRUNC('month', data_venda) AS mes,
    COUNT(*) AS quantidade_vendas,
    SUM(valor_total) AS faturamento_mensal
FROM vendas
GROUP BY DATE_TRUNC('month', data_venda)
ORDER BY mes ASC;
