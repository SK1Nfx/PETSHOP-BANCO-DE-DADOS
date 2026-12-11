ALTER TABLE pet
    ADD COLUMN observacoes TEXT;

ALTER TABLE servico
    ADD COLUMN ativo BOOLEAN NOT NULL DEFAULT TRUE;

ALTER TABLE cliente
    ADD CONSTRAINT chk_cliente_nome_nao_vazio CHECK (LENGTH(TRIM(nome)) > 0);