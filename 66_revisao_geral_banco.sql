
-- PROJETO: COLIBRI STORE
-- ETAPA 66: REVISAO GERAL DO BANCO

SELECT 'categorias' AS tabela, COUNT(*) AS registros
FROM categorias

UNION ALL

SELECT 'fornecedores', COUNT(*)
FROM fornecedores

UNION ALL

SELECT 'produtos', COUNT(*)
FROM produtos

UNION ALL

SELECT 'clientes', COUNT(*)
FROM clientes

UNION ALL

SELECT 'vendas', COUNT(*)
FROM vendas

UNION ALL

SELECT 'itens_venda', COUNT(*)
FROM itens_venda

UNION ALL

SELECT 'movimentacoes_estoque', COUNT(*)
FROM movimentacoes_estoque

ORDER BY tabela;
