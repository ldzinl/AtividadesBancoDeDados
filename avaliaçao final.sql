-- 1
SHOW DATABASES;
USE academia_movimento;
-- 2
SHOW TABLES;
-- 3
SHOW COLUMNS FROM alunos;
-- 4
SELECT COUNT(*) AS total_pagamentos FROM pagamentos;
-- 5
SELECT * FROM planos ORDER BY valor_mensal DESC;
-- 6
CREATE TABLE equipamentos (
	id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    marca VARCHAR(40) NOT NULL,
    data_compra DATE NOT NULL,
    em_uso BOOLEAN DEFAULT 1);
-- 7
ALTER TABLE equipamentos
ADD COLUMN telefone VARCHAR(15);
-- 8
DROP TABLE equipamentos;
-- 9
INSERT INTO alunos(nome, email,data_matricula, data_nascimento, plano_id)
VALUES ('Mariana Rocha', 'mariana.r@email.com', CURDATE(), '1995-06-15', 2);
-- 10
UPDATE instrutores
SET salario = salario * 1.08
WHERE salario < 3700;
-- 11
START TRANSACTION;
UPDATE alunos
SET ativo = FALSE
WHERE id =4;
SELECT id, ativo FROM alunos;
COMMIT;
-- 12
SELECT nome, email, data_matricula FROM alunos WHERE ativo = 1 ORDER BY data_matricula DESC;
-- 13
SELECT nome, salario FROM instrutores WHERE especialidade != 'Yoga' ORDER BY salario ASC;
-- 14
SELECT nome, valor_mensal FROM planos WHERE valor_mensal BETWEEN 100 AND 200;
-- 15
SELECT nome FROM alunos WHERE nome LIKE 'A%' OR nome LIKE '%Souza%';
-- 16
SELECT a.nome, p.nome FROM alunos a JOIN planos p ON a.plano_id = p.id;
-- 17
SELECT a.nome, i.nome FROM aulas a JOIN instrutores i ON a.instrutor_id = i.id;
-- 18
SELECT al.nome, au.nome, inst.nome 
FROM alunos al, aulas au, instrutores inst, inscricoes insc 
WHERE insc.aluno_id = al.id AND insc.aula_id = au.id AND insc.status = 'ativa';
-- 19
SELECT p.nome AS nome_plano, COUNT(a.id) AS quantidade_alunos
FROM planos p 
INNER JOIN alunos a ON p.id = a.plano_id
GROUP BY p.nome
HAVING COUNT(a.id) >= 1;
-- 20
SELECT especialidade, AVG (ROUND(salario, 2)) AS media_salarial 
FROM instrutores GROUP BY especialidade;
-- 21
SELECT a.nome, COUNT(i.id) AS total_inscricoes
FROM aulas AS a
JOIN inscricoes AS i ON a.id = i.aula_id
WHERE i.status = 'ativa'
GROUP BY a.id, a.nome
HAVING COUNT(i.id) > 2;
-- 22
SELECT a.nome
FROM alunos a
JOIN planos p ON a.plano_id = p.id WHERE p.valor_mensal > ( SELECT AVG(valor_mensal)FROM planos);
-- 23
SELECT nome
FROM instrutores
WHERE id NOT IN (
    SELECT instrutor_id 
    FROM aulas
);

