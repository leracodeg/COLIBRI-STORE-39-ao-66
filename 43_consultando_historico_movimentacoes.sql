
-- PROJETO: COLIBRI STORE
-- ETAPA 43: CONSULTANDO HISTORICO DE MOVIMENTACOES

SELECT
    movimentacoes_estoque.id AS movimentacao,
    produtos.nome AS produto,
    movimentacoes_estoque.tipo,
    movimentacoes_estoque.quantidade,
    movimentacoes_estoque.observacao,
    movimentacoes_estoque.data_movimentacao
FROM movimentacoes_estoque
INNER JOIN produtos
    ON movimentacoes_estoque.produto_id = produtos.id
ORDER BY movimentacoes_estoque.id ASC;
