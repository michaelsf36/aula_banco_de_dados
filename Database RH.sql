CREATE DATABASE db_rh;

CREATE TABLE db_rh(
id BIGINT  PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
salário DECIMAL,
admissão DATE,
cargo VARCHAR(255)

);

SELECT * FROM  db_rh;

INSERT INTO db_rh (nome,salário,admissão,cargo) VALUES
("JOAO",1800,'2025-07-01','Aprendiz'),
("MARCO",1800,'2025-04-02','Aprendiz'),
("BETO",5800,'2025-02-07','Dev pleno'),
("JUCA",13000,'1993-02-09','CEO'),
("ANA",3900,'2025-02-05','Dev Jr');

SELECT * FROM db_rh WHERE salário > 2000;

SELECT * FROM db_rh WHERE salário < 2000;

ALTER TABLE db_rh ADD idade INT;

SELECT * FROM db_rh;

UPDATE db_rh SET idade = 20 WHERE id = 1;
UPDATE db_rh SET idade = 34 WHERE id = 2;
UPDATE db_rh SET idade = 39 WHERE id = 3;
UPDATE db_rh SET idade = 54 WHERE id = 4;
UPDATE db_rh SET idade = 27 WHERE id = 5;

SELECT * FROM db_rh;
