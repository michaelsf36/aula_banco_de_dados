CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    ingredientes VARCHAR(255) NOT NULL,
    tamanho VARCHAR(10) NOT NULL,
    valor DECIMAL(6,2) NOT NULL,
    categoria_id BIGINT,
    
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Tradicional', 'Pizzas clássicas e mais pedidas'),
('Especial', 'Sabores diferenciados e gourmet'),
('Doce', 'Pizzas doces e sobremesas'),
('Vegetariana', 'Pizzas sem carne'),
('Premium', 'Pizzas com ingredientes selecionados');

INSERT INTO tb_pizzas (nome, ingredientes, tamanho, valor, categoria_id) VALUES
('Margherita', 'Tomate, mussarela, manjericão', 'Média', 42.00, 1),
('Calabresa', 'Calabresa, cebola, mussarela', 'Grande', 50.00, 1),
('Quatro Queijos', 'Mussarela, gorgonzola, parmesão, provolone', 'Grande', 65.00, 2),
('Frango Catupiry', 'Frango, catupiry, mussarela', 'Grande', 60.00, 2),
('Chocolate', 'Chocolate ao leite, granulado', 'Média', 55.00, 3),
('Romeu e Julieta', 'Goiabada e queijo', 'Média', 48.00, 3),
('Vegetariana', 'Legumes, mussarela, tomate seco', 'Grande', 58.00, 4),
('Camarão Premium', 'Camarão, alho, molho especial', 'Grande', 95.00, 5);

SELECT * FROM tb_pizzas
WHERE valor > 45.00;

SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

SELECT p.id, p.nome AS pizza, p.valor, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.categoria_id = c.id;

SELECT p.id, p.nome AS pizza, p.valor, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.categoria_id = c.id
WHERE c.nome = 'Doce';
