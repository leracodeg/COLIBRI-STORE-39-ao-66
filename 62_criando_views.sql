
-- PROJETO: COLIBRI STORE
-- ETAPA 62: CRIANDO VIEWS

CREATE OR REPLACE VIEW vw_relatorio_vendas AS
SELECT
    vendas.id AS numero_venda,
    clientes.nome AS cliente,
    vendas.data_venda,
    vendas.valor_total
FROM vendas
INNER JOIN clientes
    ON vendas.cliente_id = clientes.id;
