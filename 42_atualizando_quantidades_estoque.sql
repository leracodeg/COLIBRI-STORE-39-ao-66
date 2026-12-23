
-- PROJETO: COLIBRI STORE
-- ETAPA 42: ATUALIZANDO QUANTIDADES DO ESTOQUE

BEGIN;

WITH movimentacoes_pendentes AS (
    SELECT
        produto_id,
        SUM(
            CASE
                WHEN tipo = 'ENTRADA' THEN quantidade
                WHEN tipo = 'SAIDA' THEN -quantidade
            END
        ) AS saldo
    FROM movimentacoes_estoque
    WHERE estoque_atualizado = FALSE
    GROUP BY produto_id
)

UPDATE produtos
SET quantidade_estoque =
    produtos.quantidade_estoque + movimentacoes_pendentes.saldo
FROM movimentacoes_pendentes
WHERE produtos.id = movimentacoes_pendentes.produto_id;

UPDATE movimentacoes_estoque
SET estoque_atualizado = TRUE
WHERE estoque_atualizado = FALSE;

COMMIT;
