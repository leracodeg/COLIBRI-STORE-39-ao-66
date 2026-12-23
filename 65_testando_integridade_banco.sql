
-- PROJETO: COLIBRI STORE
-- ETAPA 65: TESTANDO INTEGRIDADE DO BANCO

SELECT
    'Produtos sem categoria' AS verificacao,
    COUNT(*) AS quantidade
FROM produtos
LEFT JOIN categorias
    ON produtos.categoria_id = categorias.id
WHERE categorias.id IS NULL

UNION ALL

SELECT
    'Produtos sem fornecedor',
    COUNT(*)
FROM produtos
LEFT JOIN fornecedores
    ON produtos.fornecedor_id = fornecedores.id
WHERE fornecedores.id IS NULL

UNION ALL

SELECT
    'Vendas sem cliente',
    COUNT(*)
FROM vendas
LEFT JOIN clientes
    ON vendas.cliente_id = clientes.id
WHERE clientes.id IS NULL;
