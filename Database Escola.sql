CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE estudantes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    turma VARCHAR(20) NOT NULL,
    nota DECIMAL(4,2) NOT NULL,
    frequencia INT NOT NULL
);
INSERT INTO estudantes (nome, idade, turma, nota, frequencia) VALUES
('Ana Souza', 14, '8A', 8.5, 92),
('Carlos Lima', 15, '9B', 6.8, 88),
('Fernanda Alves', 13, '7A', 9.2, 96),
('João Pedro', 14, '8A', 5.7, 81),
('Mariana Torres', 15, '9A', 7.4, 89),
('Rafael Mendes', 13, '7B', 6.3, 85),
('Bianca Rocha', 14, '8B', 8.1, 90),
('Lucas Ferreira', 15, '9B', 4.9, 76);

SELECT * FROM estudantes WHERE nota > 7.0;

SELECT * FROM estudantes WHERE nota < 7.0;




