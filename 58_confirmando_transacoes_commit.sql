
-- PROJETO: COLIBRI STORE
-- ETAPA 58: PRATICANDO COMMIT

BEGIN;

UPDATE produtos
SET descricao = 'Produto atualizado para teste de transacao'
WHERE id = 1;

COMMIT;

SELECT
    id,
    nome,
    descricao
FROM produtos
WHERE id = 1;
