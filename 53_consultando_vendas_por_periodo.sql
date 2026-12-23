
-- PROJETO: COLIBRI STORE
-- ETAPA 53: CONSULTANDO VENDAS DOS ULTIMOS 30 DIAS

SELECT
    id AS numero_venda,
    cliente_id,
    data_venda,
    valor_total
FROM vendas
WHERE data_venda >= CURRENT_TIMESTAMP - INTERVAL '30 days'
ORDER BY data_venda DESC;
