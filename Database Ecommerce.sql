CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_ecommerce(
id BIGINT PRIMARY KEY AUTO_INCREMENT,
produtos VARCHAR(255) NOT NULL,
quantidade INT,
preco DECIMAL(6,2),
estoque INT NOT NULL
);

INSERT INTO tb_ecommerce (produtos,quantidade,preco,estoque) VALUES
("TV",30,800.90,100),
("SOM",54,999.90,180);

SELECT * FROM tb_ecommerce;

SELECT * FROM tb_ecommerce WHERE preco > 500;

SELECT * FROM tb_ecommerce WHERE preco < 500;




