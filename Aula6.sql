-- exercicio 1 --
SELECT last_name,
 salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- exercicio 2 --
SELECT last_name,
 salary
FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);

-- exercicio 3 --
SELECT last_name,
 salary,
 department_id
FROM employees
WHERE salary IN (SELECT MIN(salary) FROM employees GROUP BY department_id);

-- exercicio 4 --
SELECT last_name,
 salary,
 job_id
FROM employees
WHERE salary > ALL (SELECT salary FROM employees WHERE job_id = 'IT_PROG');

-- exercicio 5 --
SELECT last_name
FROM employees
WHERE employee_id NOT IN (
    SELECT manager_id 
    FROM employees 
    WHERE manager_id IS NOT NULL
);