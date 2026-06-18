-- exercicio 1 --
SELECT e.last_name,
 e.job_id,
 d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

-- exercicio 2 --
SELECT e.last_name,
 d.department_name,
 l.city
FROM employees e
JOIN departments d ON e.department_id = d.location_id
JOIN locations l ON d.location_id = l.location_id;

-- exercicio 3 --
SELECT d.department_name,
 e.last_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id;

-- exercicio 4 --
SELECT emp.last_name AS "Sobrenome Funcionario",
 chefe.last_name AS "Sobrenome Chefe"
FROM employees emp
JOIN employees chefe ON emp.manager_id = chefe.employee_id;

-- exercicio 5 --
SELECT e.last_name,
 e.salary,
 j.job_title AS "Nivel Salarial"
FROM employees e
JOIN jobs j ON e.salary BETWEEN j.min_salary AND j.max_salary;