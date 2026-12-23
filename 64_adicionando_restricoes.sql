
-- PROJETO: COLIBRI STORE
-- ETAPA 64: ADICIONANDO RESTRICOES

ALTER TABLE produtos
ADD CONSTRAINT chk_preco_produto
CHECK (preco >= 0);

ALTER TABLE produtos
ADD CONSTRAINT chk_estoque_produto
CHECK (quantidade_estoque >= 0);

ALTER TABLE vendas
ADD CONSTRAINT chk_valor_total_venda
CHECK (valor_total >= 0);
