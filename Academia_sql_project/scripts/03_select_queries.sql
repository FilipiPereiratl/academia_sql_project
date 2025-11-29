-- Consultar alunos e seus planos pagos
SELECT a.nome, p.nome_plano, pg.data_pagamento
FROM ALUNO a
JOIN PAGAMENTO pg ON a.aluno_id = pg.aluno_id
JOIN PLANO p ON pg.plano_id = p.plano_id;

-- Consultar exercícios do treino 1
SELECT t.treino_id, e.nome_exercicio, te.series, te.repeticoes
FROM TREINO_EXERCICIO te
JOIN EXERCICIO e ON te.exercicio_id = e.exercicio_id
JOIN TREINO t ON te.treino_id = t.treino_id
WHERE t.treino_id = 1;

-- Consultar frequência dos alunos
SELECT f.aluno_id, a.nome, f.data_entrada
FROM FREQUENCIA f
JOIN ALUNO a ON f.aluno_id = a.aluno_id
ORDER BY f.data_entrada DESC
LIMIT 5;
