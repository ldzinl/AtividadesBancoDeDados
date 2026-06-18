-- exercicio 1 --
SELECT 
    AVG(salary) AS "Media Salarial", 
    MAX(salary) AS "Maior Salario", 
    MIN(salary) AS "Menor Salario"
FROM employees;

-- exercicio 2 --
SELECT COUNT(DISTINCT job_id) AS "Total de Cargos Unicos"
FROM employees;

-- exercicio 3 --
SELECT department_id,
SUM(salary) AS "Folha de Pagamento"
FROM employees
GROUP BY department_id;

-- exercicio 4 --
SELECT department_id,
AVG(salary) AS "Media Salarial"
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 7000;

-- exercicio 5 --
SELECT MAX(media_salarial) AS "Maior Media"
FROM (SELECT AVG(salary) AS media_salarial
FROM employees
GROUP BY department_id
) AS tabela_de_medias;
