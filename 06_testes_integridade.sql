-- teste UNIQUE: tentar cadastrar CPF ja existente
INSERT INTO cliente (nome, cpf, telefone, email)
VALUES ('Teste CPF', '48291038471', '(18) 99999-0000', 'teste1@email.com');

-- teste CHECK: tentar cadastrar funcionario com salario negativo
INSERT INTO funcionario (nome, cpf, cargo, salario, data_admissao)
VALUES ('Teste Salario', '12345678901', 'Banhista', -500.00, '2026-11-01');

-- teste CHECK: tentar cadastrar pet com porte invalido
INSERT INTO pet (id_cliente, nome, especie, porte, sexo)
VALUES (1, 'Bolinha', 'Cachorro', 'Gigante', 'M');

-- teste NOT NULL: tentar cadastrar pet sem nome
INSERT INTO pet (id_cliente, nome, especie, porte, sexo)
VALUES (1, NULL, 'Gato', 'Pequeno', 'F');

-- teste FK (ON DELETE RESTRICT): tentar excluir cliente que ainda tem pets
DELETE FROM cliente
WHERE id_cliente = 1;
-- teste FK (referencia a registro inexistente): tentar cadastrar pet para cliente que nao existe
INSERT INTO pet (id_cliente, nome, especie, porte, sexo)
VALUES (999, 'Toby', 'Cachorro', 'Medio', 'M');