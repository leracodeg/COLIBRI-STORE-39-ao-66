
-- PROJETO: COLIBRI STORE
-- ETAPA 52: CONTANDO COMPRAS POR CLIENTE

SELECT
    clientes.id,
    clientes.nome AS cliente,
    COUNT(vendas.id) AS quantidade_compras
FROM clientes
LEFT JOIN vendas
    ON clientes.id = vendas.cliente_id
GROUP BY clientes.id, clientes.nome
ORDER BY quantidade_compras DESC, clientes.nome ASC;
