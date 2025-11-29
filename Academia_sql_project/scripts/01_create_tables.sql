CREATE TABLE ALUNO (
  aluno_id INT PRIMARY KEY,
  nome VARCHAR(100),
  cpf VARCHAR(20),
  data_nascimento DATE,
  email VARCHAR(100),
  telefone VARCHAR(20),
  data_matricula DATE
);

CREATE TABLE INSTRUTOR (
  instrutor_id INT PRIMARY KEY,
  nome VARCHAR(100),
  cpf VARCHAR(20),
  especialidade VARCHAR(100),
  telefone VARCHAR(20),
  email VARCHAR(100)
);

CREATE TABLE PLANO (
  plano_id INT PRIMARY KEY,
  nome_plano VARCHAR(50),
  duracao_dias INT,
  preco DECIMAL(10,2)
);

CREATE TABLE PAGAMENTO (
  pagamento_id INT PRIMARY KEY,
  aluno_id INT,
  plano_id INT,
  valor DECIMAL(10,2),
  data_pagamento DATE,
  forma_pagamento VARCHAR(50),
  status VARCHAR(20),
  FOREIGN KEY (aluno_id) REFERENCES ALUNO(aluno_id),
  FOREIGN KEY (plano_id) REFERENCES PLANO(plano_id)
);

CREATE TABLE TREINO (
  treino_id INT PRIMARY KEY,
  aluno_id INT,
  instrutor_id INT,
  data_prescricao DATE,
  observacoes VARCHAR(255),
  FOREIGN KEY (aluno_id) REFERENCES ALUNO(aluno_id),
  FOREIGN KEY (instrutor_id) REFERENCES INSTRUTOR(instrutor_id)
);

CREATE TABLE EXERCICIO (
  exercicio_id INT PRIMARY KEY,
  nome_exercicio VARCHAR(100),
  descricao VARCHAR(255)
);

CREATE TABLE TREINO_EXERCICIO (
  treino_id INT,
  exercicio_id INT,
  series INT,
  repeticoes INT,
  carga VARCHAR(20),
  PRIMARY KEY (treino_id, exercicio_id),
  FOREIGN KEY (treino_id) REFERENCES TREINO(treino_id),
  FOREIGN KEY (exercicio_id) REFERENCES EXERCICIO(exercicio_id)
);

CREATE TABLE FREQUENCIA (
  frequencia_id INT PRIMARY KEY,
  aluno_id INT,
  data_entrada DATETIME,
  modo_registro VARCHAR(50),
  FOREIGN KEY (aluno_id) REFERENCES ALUNO(aluno_id)
);

CREATE TABLE AVALIACAO_FISICA (
  avaliacao_id INT PRIMARY KEY,
  aluno_id INT,
  data_avaliacao DATE,
  peso DECIMAL(5,2),
  altura DECIMAL(5,2),
  imc DECIMAL(5,2),
  FOREIGN KEY (aluno_id) REFERENCES ALUNO(aluno_id)
);
