
-- PROJETO: COLIBRI STORE
-- ETAPA 46: RELATORIO GERAL DE ESTOQUE

SELECT
    produtos.id AS id_produto,
    produtos.nome AS produto,
    categorias.nome AS categoria,
    fornecedores.nome AS fornecedor,
    produtos.preco,
    produtos.quantidade_estoque AS estoque_atual,

    COALESCE(
        SUM(
            CASE
                WHEN movimentacoes_estoque.tipo = 'ENTRADA'
                THEN movimentacoes_estoque.quantidade
                ELSE 0
            END
        ), 0
    ) AS total_entradas,

    COALESCE(
        SUM(
            CASE
                WHEN movimentacoes_estoque.tipo = 'SAIDA'
                THEN movimentacoes_estoque.quantidade
                ELSE 0
            END
        ), 0
    ) AS total_saidas

FROM produtos

INNER JOIN categorias
    ON produtos.categoria_id = categorias.id

INNER JOIN fornecedores
    ON produtos.fornecedor_id = fornecedores.id

LEFT JOIN movimentacoes_estoque
    ON produtos.id = movimentacoes_estoque.produto_id

GROUP BY
    produtos.id,
    produtos.nome,
    categorias.nome,
    fornecedores.nome,
    produtos.preco,
    produtos.quantidade_estoque

ORDER BY produtos.nome ASC;
