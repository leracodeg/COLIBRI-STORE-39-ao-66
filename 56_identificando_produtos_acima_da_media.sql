
-- PROJETO: COLIBRI STORE
-- ETAPA 56: IDENTIFICANDO PRODUTOS ACIMA DA MEDIA

SELECT
    produtos.nome AS produto,
    SUM(itens_venda.quantidade) AS quantidade_vendida
FROM itens_venda
INNER JOIN produtos
    ON itens_venda.produto_id = produtos.id
GROUP BY produtos.id, produtos.nome
HAVING SUM(itens_venda.quantidade) > (
    SELECT AVG(vendas_por_produto.quantidade_total)
    FROM (
        SELECT
            SUM(quantidade) AS quantidade_total
        FROM itens_venda
        GROUP BY produto_id
    ) AS vendas_por_produto
)
ORDER BY quantidade_vendida DESC;
