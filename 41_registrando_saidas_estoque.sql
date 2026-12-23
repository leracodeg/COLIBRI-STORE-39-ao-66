
-- PROJETO: COLIBRI STORE
-- ETAPA 41: REGISTRANDO SAIDAS DE ESTOQUE

INSERT INTO movimentacoes_estoque
(produto_id, tipo, quantidade, observacao)
VALUES
(1, 'SAIDA', 1, 'Venda de notebook'),
(2, 'SAIDA', 2, 'Venda de mouses'),
(5, 'SAIDA', 1, 'Venda de camiseta'),
(3, 'SAIDA', 1, 'Venda de caderno');
