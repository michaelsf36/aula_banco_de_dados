CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    descricao VARCHAR(255),
    preco DECIMAL(8,2) NOT NULL,
    estoque INT NOT NULL,
    categoria_id BIGINT,
    
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Medicamentos', 'Produtos farmacêuticos para tratamento de doenças'),
('Higiene', 'Produtos de cuidados pessoais e higiene'),
('Cosméticos', 'Produtos de beleza e estética'),
('Vitaminas', 'Suplementos vitamínicos e minerais'),
('Infantil', 'Produtos destinados ao público infantil');

INSERT INTO tb_produtos (nome, descricao, preco, estoque, categoria_id) VALUES
('Paracetamol 750mg', 'Analgesico e antitérmico', 12.50, 100, 1),
('Ibuprofeno 400mg', 'Anti-inflamatório e analgésico', 18.90, 80, 1),
('Shampoo Anticaspa', 'Controle de caspas e limpeza profunda', 32.00, 50, 2),
('Creme Hidratante Facial', 'Hidratação para todos os tipos de pele', 58.00, 40, 3),
('Vitamina C 500mg', 'Reforço imunológico', 45.00, 60, 4),
('Óleo Corporal', 'Hidratação corporal', 55.00, 30, 3),
('Fralda BabySoft P', 'Pacote com 30 unidades', 39.90, 70, 5),
('Colônia Infantil', 'Aroma suave para crianças', 22.90, 45, 5);

SELECT * FROM tb_produtos
WHERE preco > 50.00;

SELECT * FROM tb_produtos
WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

SELECT p.id, p.nome AS produto, p.preco, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id;

SELECT p.id, p.nome AS produto, p.preco, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id
WHERE c.nome = 'Cosméticos';

