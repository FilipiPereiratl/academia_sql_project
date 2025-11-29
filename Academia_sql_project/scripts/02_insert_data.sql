INSERT INTO ALUNO VALUES
(1, 'João Silva', '12345678900', '1990-05-10', 'joao@email.com', '11999990000', '2024-01-10'),
(2, 'Maria Souza', '98765432100', '1995-08-22', 'maria@email.com', '11988887777', '2024-01-12');

INSERT INTO INSTRUTOR VALUES
(1, 'Carlos Almeida', '11122233344', 'Musculação', '11977776666', 'carlos@academia.com'),
(2, 'Fernanda Lima', '55566677788', 'Cardio', '11966665555', 'fernanda@academia.com');

INSERT INTO PLANO VALUES
(1, 'Mensal', 30, 99.90),
(2, 'Trimestral', 90, 249.90);

INSERT INTO PAGAMENTO VALUES
(1, 1, 1, 99.90, '2024-01-10', 'Cartão', 'Pago'),
(2, 2, 2, 249.90, '2024-01-12', 'Pix', 'Pago');

INSERT INTO TREINO VALUES
(1, 1, 1, '2024-02-01', 'Treino A'),
(2, 2, 2, '2024-02-03', 'Treino B');

INSERT INTO EXERCICIO VALUES
(1, 'Supino', 'Exercício para peitoral'),
(2, 'Agachamento', 'Exercício para pernas');

INSERT INTO TREINO_EXERCICIO VALUES
(1, 1, 3, 10, '40kg'),
(2, 2, 4, 12, '50kg');

INSERT INTO FREQUENCIA VALUES
(1, 1, '2024-02-10 08:00:00', 'Biometria'),
(2, 2, '2024-02-11 09:30:00', 'Biometria');

INSERT INTO AVALIACAO_FISICA VALUES
(1, 1, '2024-02-15', 80.0, 1.75, 26.1),
(2, 2, '2024-02-16', 60.0, 1.62, 22.9);
