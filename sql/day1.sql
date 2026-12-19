1.SELECT name,department,salary
FROM employees
WHERE department='IT'
AND salary>40000
ORDER BY salary DESC;

2.SELECT DISTINCT city
FROM employees
WHERE department!='HR';

3.SELECT name,department,salary 
FROM employees
WHERE salary BETWEEN 35000 AND 60000
AND department!='Finance'
ORDER BY salary ASC;

4.SELECT name, department
FROM employees
WHERE (name LIKE 'P%' OR name LIKE 'R%')
AND salary > 35000
AND department != 'Finance'
ORDER BY name ASC;

5.SELECT name, department, city, salary
FROM employees
WHERE department IN ('IT', 'HR')
AND city NOT IN ('Mumbai')
AND salary > 30000
ORDER BY salary DESC;

6.SELECT name,department
FROM employees
WHERE manager_id IS NULL
ORDER BY name ASC;

7.SELECT name,department,salary,city
FROM employees
WHERE salary>=40000
AND department IN ('IT','Finance')
AND city NOT IN ('Thane')
ORDER BY department ASC,salary DESC;

8.SELECT name,city,salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

9.SELECT name,department,salary,city
FROM employees
WHERE salary>=40000
AND department IN ('HR','IT')
AND (city='Mumbai' OR manager_id IS NULL)
AND salary!=45000
ORDER BY salary DESC;

10.SELECT name,department,salary,city
FROM employees
WHERE salary BETWEEN 35000 AND 75000
AND department IN ('IT','HR','Finance')
AND city!='Pune'
AND name NOT LIKE 'S%'
AND (salary>55000 OR manager_id IS NULL)
ORDER BY salary DESC
LIMIT 3;