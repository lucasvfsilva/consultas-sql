-- Banco "escola" do curso de SQL. Rode este arquivo inteiro uma vez no MySQL Workbench (botão do raio).
-- Pode rodar de novo quando quiser: ele apaga e recria tudo do zero.

DROP DATABASE IF EXISTS escola;
CREATE DATABASE escola DEFAULT CHARACTER SET utf8mb4;
USE escola;

CREATE TABLE alunos (
  id           INT PRIMARY KEY,
  nome         VARCHAR(50) NOT NULL,
  curso        VARCHAR(40) NOT NULL,
  ano_ingresso INT NOT NULL
);

CREATE TABLE disciplinas (
  id       INT PRIMARY KEY,
  nome     VARCHAR(50) NOT NULL,
  creditos INT NOT NULL
);

CREATE TABLE matriculas (
  aluno_id      INT NOT NULL,
  disciplina_id INT NOT NULL,
  nota          DECIMAL(3,1),
  PRIMARY KEY (aluno_id, disciplina_id),
  FOREIGN KEY (aluno_id) REFERENCES alunos(id),
  FOREIGN KEY (disciplina_id) REFERENCES disciplinas(id)
);

INSERT INTO alunos (id, nome, curso, ano_ingresso) VALUES
  (1,  'Ana Souza',         'Engenharia da Computação', 2022),
  (2,  'Bruno Lima',        'Ciência da Computação',    2021),
  (3,  'Carla Dias',        'Engenharia da Computação', 2023),
  (4,  'Diego Rocha',       'Engenharia Elétrica',      2020),
  (5,  'Eduarda Melo',      'Ciência da Computação',    2024),
  (6,  'Felipe Nunes',      'Engenharia da Computação', 2021),
  (7,  'Gabriela Alves',    'Engenharia Elétrica',      2023),
  (8,  'Henrique Costa',    'Ciência da Computação',    2019),
  (9,  'Isabela Freitas',   'Engenharia da Computação', 2024),
  (10, 'João Pedro Santos', 'Tecnologia da Informação', 2022),
  (11, 'Larissa Gomes',     'Ciência da Computação',    2023),
  (12, 'Marcos Vieira',     'Engenharia da Computação', 2020),
  (13, 'Natália Ramos',     'Engenharia Elétrica',      2025);

INSERT INTO disciplinas (id, nome, creditos) VALUES
  (1, 'Banco de Dados',                  4),
  (2, 'Estruturas de Dados',             6),
  (3, 'Arquitetura de Computadores',     4),
  (4, 'Cálculo Numérico',                4),
  (5, 'Redes de Computadores',           4),
  (6, 'Programação Orientada a Objetos', 6),
  (7, 'Introdução à Robótica',           2),
  (8, 'Engenharia de Software',          4),
  (9, 'Inteligência Artificial',         4);

INSERT INTO matriculas (aluno_id, disciplina_id, nota) VALUES
  (1, 1, 8.5), (1, 2, 7.0), (1, 3, 6.5),
  (2, 1, 9.0), (2, 2, 4.5), (2, 5, 7.5),
  (3, 1, 6.0), (3, 4, 3.5), (3, 6, 8.0),
  (4, 3, 5.0), (4, 7, 9.5),
  (5, 1, 10.0), (5, 2, 8.0),
  (6, 2, 4.0), (6, 4, 6.5), (6, 8, 7.0),
  (7, 3, 7.5), (7, 7, 8.5),
  (8, 5, 6.0), (8, 6, 4.8), (8, 8, 9.0),
  (9, 1, 7.0), (9, 6, 5.5),
  (10, 5, 8.0), (10, 8, 2.5),
  (11, 1, 9.5), (11, 2, 6.0), (11, 4, 7.5);
