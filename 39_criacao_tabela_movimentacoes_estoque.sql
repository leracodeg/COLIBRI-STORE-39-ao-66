
-- PROJETO: COLIBRI STORE
-- ETAPA 39: CRIANDO TABELA DE MOVIMENTACOES

CREATE TABLE movimentacoes_estoque (
    id SERIAL PRIMARY KEY,
    produto_id INTEGER NOT NULL,
    tipo VARCHAR(10) NOT NULL,
    quantidade INTEGER NOT NULL,
    observacao TEXT,
    data_movimentacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estoque_atualizado BOOLEAN DEFAULT FALSE,

    CONSTRAINT fk_movimentacoes_produtos
        FOREIGN KEY (produto_id) REFERENCES produtos(id),

    CONSTRAINT chk_tipo_movimentacao
        CHECK (tipo IN ('ENTRADA', 'SAIDA')),

    CONSTRAINT chk_quantidade_movimentacao
        CHECK (quantidade > 0)
);
