-- UPDATE 1 (individual): atualizar telefone de um cliente
SELECT id_cliente, nome, telefone FROM cliente WHERE id_cliente = 1;

UPDATE cliente
SET telefone = '(18) 99642-9999'
WHERE id_cliente = 1;

SELECT id_cliente, nome, telefone FROM cliente WHERE id_cliente = 1;

-- UPDATE 2 (varios registros por condicao): preencher observacoes nulas dos pets
SELECT id_pet, nome, observacoes FROM pet WHERE observacoes IS NULL;

UPDATE pet
SET observacoes = 'Sem observacoes'
WHERE observacoes IS NULL;

SELECT id_pet, nome, observacoes FROM pet WHERE observacoes = 'Sem observacoes';

-- UPDATE 3 (com calculo): reajuste de 10% no salario dos tosadores
SELECT id_funcionario, nome, cargo, salario FROM funcionario WHERE cargo = 'Tosador';

UPDATE funcionario
SET salario = salario * 1.10
WHERE cargo = 'Tosador';

SELECT id_funcionario, nome, cargo, salario FROM funcionario WHERE cargo = 'Tosador';

-- DELETE 1: remover cliente que nao possui pets cadastrados
SELECT id_cliente, nome FROM cliente WHERE id_cliente = 6;

DELETE FROM cliente
WHERE id_cliente = 6;

SELECT id_cliente, nome FROM cliente WHERE id_cliente = 6;

-- DELETE 2: remover servico que nunca foi usado em atendimentos
SELECT id_servico, nome FROM servico WHERE id_servico = 6;

DELETE FROM servico
WHERE id_servico = 6;

SELECT id_servico, nome FROM servico WHERE id_servico = 6;

-- DELETE 3 (tratando dependencia): remover atendimento cancelado e seus itens
SELECT * FROM atendimento_servico WHERE id_atendimento = 10;
SELECT id_atendimento, status FROM atendimento WHERE id_atendimento = 10;

DELETE FROM atendimento_servico
WHERE id_atendimento = 10;

DELETE FROM atendimento
WHERE id_atendimento = 10;

SELECT * FROM atendimento_servico WHERE id_atendimento = 10;
SELECT id_atendimento, status FROM atendimento WHERE id_atendimento = 10;