
-- PROJETO: COLIBRI STORE
-- ETAPA 55: CONSULTANDO FATURAMENTO POR CATEGORIA

SELECT
    categorias.nome AS categoria,
    SUM(
        itens_venda.quantidade * itens_venda.preco_unitario
    ) AS faturamento_categoria
FROM itens_venda
INNER JOIN produtos
    ON itens_venda.produto_id = produtos.id
INNER JOIN categorias
    ON produtos.categoria_id = categorias.id
GROUP BY categorias.id, categorias.nome
ORDER BY faturamento_categoria DESC;
