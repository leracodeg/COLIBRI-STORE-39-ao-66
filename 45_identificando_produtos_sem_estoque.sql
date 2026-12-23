
-- PROJETO: COLIBRI STORE
-- ETAPA 45: IDENTIFICANDO PRODUTOS SEM ESTOQUE

SELECT
    id,
    nome,
    quantidade_estoque
FROM produtos
WHERE quantidade_estoque = 0
ORDER BY nome ASC;
