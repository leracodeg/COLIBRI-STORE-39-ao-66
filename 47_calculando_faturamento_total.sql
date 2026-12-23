
-- PROJETO: COLIBRI STORE
-- ETAPA 47: CALCULANDO FATURAMENTO TOTAL

SELECT
    COUNT(*) AS quantidade_vendas,
    SUM(valor_total) AS faturamento_total,
    AVG(valor_total) AS ticket_medio
FROM vendas;
