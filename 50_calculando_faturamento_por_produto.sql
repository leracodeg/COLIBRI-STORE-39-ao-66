
-- PROJETO: COLIBRI STORE
-- ETAPA 50: CALCULANDO FATURAMENTO POR PRODUTO

SELECT
    produtos.nome AS produto,
    SUM(
        itens_venda.quantidade * itens_venda.preco_unitario
    ) AS faturamento_produto
FROM itens_venda
INNER JOIN produtos
    ON itens_venda.produto_id = produtos.id
GROUP BY produtos.id, produtos.nome
ORDER BY faturamento_produto DESC;
