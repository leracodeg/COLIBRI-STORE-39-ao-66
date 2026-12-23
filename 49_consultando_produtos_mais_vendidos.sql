
-- PROJETO: COLIBRI STORE
-- ETAPA 49: CONSULTANDO PRODUTOS MAIS VENDIDOS

SELECT
    produtos.id,
    produtos.nome AS produto,
    SUM(itens_venda.quantidade) AS quantidade_vendida
FROM itens_venda
INNER JOIN produtos
    ON itens_venda.produto_id = produtos.id
GROUP BY produtos.id, produtos.nome
ORDER BY quantidade_vendida DESC;
