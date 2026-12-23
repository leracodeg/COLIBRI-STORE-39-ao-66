
-- PROJETO: COLIBRI STORE
-- ETAPA 59: PRATICANDO ROLLBACK

BEGIN;

UPDATE produtos
SET descricao = 'Alteracao temporaria para teste'
WHERE id = 1;

ROLLBACK;

SELECT
    id,
    nome,
    descricao
FROM produtos
WHERE id = 1;
