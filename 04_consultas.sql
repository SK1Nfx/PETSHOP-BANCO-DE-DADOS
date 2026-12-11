-- Q01 - cachorros de porte pequeno
SELECT id_pet, nome, raca, sexo
FROM pet
WHERE especie = 'Cachorro' AND porte = 'Pequeno';

-- Q02 - servicos com "tosa" no nome
SELECT id_servico, nome, valor_base, duracao_minutos
FROM servico
WHERE nome ILIKE '%tosa%';

-- Q03 - atendimentos de outubro de 2026
SELECT id_atendimento, id_pet, data_hora, status, valor_total
FROM atendimento
WHERE data_hora BETWEEN '2026-10-01 00:00:00' AND '2026-10-31 23:59:59';

-- Q04 - pets sem data de nascimento ou sem observacao
SELECT id_pet, nome, especie, data_nascimento, observacoes
FROM pet
WHERE data_nascimento IS NULL OR observacoes IS NULL;

-- Q05 - 3 servicos mais caros
SELECT nome, valor_base, duracao_minutos
FROM servico
ORDER BY valor_base DESC
LIMIT 3;

-- Q06 (P01) - pets da Mariana Ribeiro
SELECT c.nome AS cliente, p.nome AS pet, p.especie, p.raca, p.porte
FROM cliente c
JOIN pet p ON p.id_cliente = c.id_cliente
WHERE c.nome = 'Mariana Ribeiro';

-- Q07 (P02) - atendimentos concluidos em outubro com cliente, pet e funcionario
SELECT a.id_atendimento, a.data_hora, c.nome AS cliente, p.nome AS pet, f.nome AS funcionario, a.valor_total
FROM atendimento a
JOIN pet p ON p.id_pet = a.id_pet
JOIN cliente c ON c.id_cliente = p.id_cliente
JOIN funcionario f ON f.id_funcionario = a.id_funcionario
WHERE a.status = 'Concluido'
AND a.data_hora BETWEEN '2026-10-01 00:00:00' AND '2026-10-31 23:59:59'
ORDER BY a.data_hora;

-- Q08 (P03) - todos os pets e atendimentos (mesmo quem nunca foi atendido)
SELECT p.id_pet, p.nome AS pet, p.especie, a.id_atendimento, a.data_hora, a.status
FROM pet p
LEFT JOIN atendimento a ON a.id_pet = p.id_pet
ORDER BY p.id_pet;

-- Q09 (P04) - total de atendimentos concluidos e faturamento por funcionario
SELECT f.nome AS funcionario, COUNT(a.id_atendimento) AS qtd_atendimentos, SUM(a.valor_total) AS total_faturado
FROM funcionario f
JOIN atendimento a ON a.id_funcionario = f.id_funcionario
WHERE a.status = 'Concluido'
GROUP BY f.id_funcionario, f.nome
ORDER BY total_faturado DESC;

-- Q10 - media, minimo e maximo dos atendimentos por status
SELECT status, COUNT(*) AS qtd, ROUND(AVG(valor_total), 2) AS media, MIN(valor_total) AS menor, MAX(valor_total) AS maior
FROM atendimento
GROUP BY status;

-- Q11 (P05) - servicos que faturaram mais de 200 reais em atendimentos concluidos
SELECT s.nome AS servico, SUM(ats.quantidade) AS qtd_realizada, SUM(ats.valor_cobrado * ats.quantidade) AS faturamento
FROM servico s
JOIN atendimento_servico ats ON ats.id_servico = s.id_servico
JOIN atendimento a ON a.id_atendimento = ats.id_atendimento
WHERE a.status = 'Concluido'
GROUP BY s.id_servico, s.nome
HAVING SUM(ats.valor_cobrado * ats.quantidade) > 200
ORDER BY faturamento DESC;

-- Q12 - atendimentos concluidos com valor acima da media
SELECT a.id_atendimento, p.nome AS pet, a.data_hora, a.valor_total
FROM atendimento a
JOIN pet p ON p.id_pet = a.id_pet
WHERE a.status = 'Concluido'
AND a.valor_total > (
    SELECT AVG(valor_total)
    FROM atendimento
    WHERE status = 'Concluido'
)
ORDER BY a.valor_total DESC;