CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_personagens (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(30) NOT NULL,
poder_ataque INT NOT NULL,
poder_defesa INT NOT NULL,
nivel INT NOT NULL,
classe_id BIGINT,

FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome, descricao) VALUES
('Guerreiro', 'Especialista em combate corpo a corpo'),
('Mago', 'Usuário de magias ofensivas de longo alcance'),
('Arqueiro', 'Atacante de longa distância com alta precisão'),
('Assassino', 'Especialista em furtividade e ataques críticos'),
('Clérigo', 'Personagem de suporte com habilidades de cura');

INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES
('Guthix', 2500, 1500, 12, 1),
('Zaros', 3000, 900, 18, 2),
('Zamorak', 1800, 1400, 10, 5),
('Saradomin', 3200, 800, 20, 4),
('Caelus', 2100, 1200, 13, 3),
('Corvin', 1950, 1000, 11, 3),
('Balthor', 1600, 2000, 9, 1),
('Seraphim', 2800, 1700, 15, 5);

SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

SELECT p.id, p.nome, p.poder_ataque, p.poder_defesa, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c ON p.classe_id = c.id;

SELECT p.id, p.nome, p.poder_ataque, p.poder_defesa, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c ON p.classe_id = c.id
WHERE c.nome = 'Guerreiro';
