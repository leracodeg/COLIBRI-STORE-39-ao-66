
-- PROJETO: COLIBRI STORE
-- ETAPA 51: IDENTIFICANDO CLIENTES QUE MAIS COMPRAM

SELECT
    clientes.id,
    clientes.nome AS cliente,
    COUNT(vendas.id) AS quantidade_compras,
    SUM(vendas.valor_total) AS total_gasto
FROM clientes
INNER JOIN vendas
    ON clientes.id = vendas.cliente_id
GROUP BY clientes.id, clientes.nome
ORDER BY total_gasto DESC;
