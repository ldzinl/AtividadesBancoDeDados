-- exercicio 1 --
INSERT INTO departments
VALUES (280, 'Pesquisa');

-- exercicio 2 --
UPDATE employees 
SET salary = salary * 1.15 
WHERE department_id = 60;

-- exercicio 3 --
CREATE TABLE devs_backup LIKE employees;

INSERT INTO devs_backup 
SELECT * FROM employees WHERE job_id = 'IT_PROG';

-- exercicio 4 --
DELETE FROM departments 
WHERE department_id = 280;

-- exercicio 5 --
START TRANSACTION;
UPDATE employees 
SET salary = salary * 1.50;
ROLLBACK;