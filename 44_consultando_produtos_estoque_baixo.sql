
-- PROJETO: COLIBRI STORE
-- ETAPA 44: CONSULTANDO PRODUTOS COM ESTOQUE BAIXO

SELECT
    id,
    nome,
    quantidade_estoque
FROM produtos
WHERE quantidade_estoque <= 15
ORDER BY quantidade_estoque ASC;
