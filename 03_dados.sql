INSERT INTO cliente (nome, cpf, telefone, email, data_cadastro) VALUES
('Joao Pedro Nogueira', '48291038471', '(18) 99642-8190', 'jpedro.nog@gmail.com', '2026-01-18'),
('Mariana Ribeiro', '39104827560', '(18) 99715-3342', 'mari.ribeiro98@hotmail.com', '2026-02-04'),
('Gabriel Santana', '51928374612', '(18) 98123-7741', 'gsantana@gmail.com', '2026-02-27'),
('Larissa Oliveira', '27481930584', '(18) 99184-0923', 'lari.oliveira@outlook.com', '2026-03-14'),
('Renato Augusto Lima', '63829104752', '(18) 99603-5518', 'renatolima@gmail.com', '2026-04-09'),
('Fernanda Martins', '19482736501', '(18) 99788-1204', 'fer.martins@gmail.com', '2026-05-22');

INSERT INTO funcionario (nome, cpf, cargo, salario, data_admissao) VALUES
('Rodrigo Barbosa', '74829103645', 'Tosador', 2350.00, '2024-04-12'),
('Beatriz Almeida', '82910475632', 'Banhista', 1900.00, '2024-09-05'),
('Dr. Gustavo Henrique', '91038472619', 'Veterinario', 5400.00, '2023-06-01'),
('Aline Ferreira', '30495827164', 'Tosador', 2450.00, '2025-02-10'),
('Thiago Pereira', '61728394051', 'Recepcionista', 1850.00, '2025-05-19');

INSERT INTO servico (nome, descricao, valor_base, duracao_minutos, ativo) VALUES
('Banho', 'Banho completo com secagem e corte de unhas', 55.00, 45, TRUE),
('Tosa Higienica', 'Tosa nas patas, rosto e regiao intima', 40.00, 30, TRUE),
('Consulta Veterinaria', 'Atendimento clinico geral', 130.00, 40, TRUE),
('Vacina V10', 'Aplicacao de vacina importada', 90.00, 15, TRUE),
('Tosa na Tesoura', 'Tosa completa feita na tesoura', 95.00, 60, TRUE),
('Hidratacao', 'Mascara hidratante para pelos longos', 70.00, 35, TRUE);

INSERT INTO pet (id_cliente, nome, especie, raca, porte, sexo, data_nascimento, observacoes) VALUES
(1, 'Pacoca', 'Cachorro', 'SRD', 'Medio', 'M', '2022-03-15', 'Docil, mas tem medo de secador'),
(1, 'Nina', 'Gato', 'Siames', 'Pequeno', 'F', '2023-07-20', NULL),
(2, 'Bento', 'Cachorro', 'Pug', 'Pequeno', 'M', '2021-10-08', 'Alergia a perfume'),
(3, 'Amora', 'Cachorro', 'Shih Tzu', 'Pequeno', 'F', NULL, 'Nos no pelo perto da orelha'),
(4, 'Zeus', 'Cachorro', 'Rottweiler', 'Grande', 'M', '2020-05-11', 'Usar focinheira'),
(5, 'Pipoca', 'Gato', 'Persa', 'Pequeno', 'F', '2024-02-14', NULL),
(2, 'Fred', 'Cachorro', 'Labrador', 'Grande', 'M', NULL, NULL);

INSERT INTO atendimento (id_pet, id_funcionario, data_hora, status, valor_total) VALUES
(1, 1, '2026-10-03 09:30:00', 'Concluido', 95.00),
(2, 3, '2026-10-06 15:00:00', 'Concluido', 130.00),
(3, 3, '2026-10-11 10:15:00', 'Concluido', 145.00),
(4, 4, '2026-10-14 11:30:00', 'Concluido', 95.00),
(5, 1, '2026-10-18 14:00:00', 'Concluido', 95.00),
(1, 3, '2026-10-22 16:30:00', 'Concluido', 310.00),
(6, 2, '2026-10-27 09:00:00', 'Concluido', 55.00),
(3, 4, '2026-11-04 13:30:00', 'Em andamento', 135.00),
(4, 2, '2026-11-11 10:00:00', 'Agendado', 55.00),
(5, 3, '2026-11-15 17:00:00', 'Cancelado', 130.00);

INSERT INTO atendimento_servico (id_atendimento, id_servico, valor_cobrado, quantidade) VALUES
(1, 1, 55.00, 1),
(1, 2, 40.00, 1),
(2, 3, 130.00, 1),
(3, 1, 55.00, 1),
(3, 4, 90.00, 1),
(4, 5, 95.00, 1),
(5, 1, 55.00, 1),
(5, 2, 40.00, 1),
(6, 3, 130.00, 1),
(6, 4, 90.00, 2),
(7, 1, 55.00, 1),
(8, 2, 40.00, 1),
(8, 5, 95.00, 1),
(9, 1, 55.00, 1),
(10, 3, 130.00, 1);