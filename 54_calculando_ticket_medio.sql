
-- PROJETO: COLIBRI STORE
-- ETAPA 54: CALCULANDO TICKET MEDIO

SELECT
    COUNT(*) AS quantidade_vendas,
    SUM(valor_total) AS faturamento_total,
    ROUND(AVG(valor_total), 2) AS ticket_medio
FROM vendas;
