
-- PROJETO: COLIBRI STORE
-- ETAPA 60: CRIANDO INDICES

CREATE INDEX idx_produtos_nome
ON produtos(nome);

CREATE INDEX idx_vendas_data
ON vendas(data_venda);

CREATE INDEX idx_clientes_nome
ON clientes(nome);
