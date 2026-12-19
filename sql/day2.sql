1.SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY department ASC;

2.SELECT department,SUM(salary) AS total_salary
FROM employees
GROUP BY department
ORDER BY total_salary ASC;

3.SELECT department,ROUND(AVG(salary),2) AS avg_salary
FROM employees
GROUP BY department
ORDER BY avg_salary DESC;

4.SELECT department,MIN(salary) AS min_salary,MAX(salary) AS max_salary
FROM employees
GROUP BY department
ORDER BY department ASC;

5.SELECT department,ROUND(AVG(salary),2) AS avg_salary
FROM employees
GROUP BY department
HAVING avg_salary>45000
ORDER BY avg_salary DESC;

6.SELECT department, AVG(salary) AS avg_salary
FROM (
    SELECT department, salary
    FROM employees
    WHERE salary > 40000
) AS filtered_employees
GROUP BY department
HAVING AVG(salary) > 50000
ORDER BY avg_salary DESC;

7.SELECT department,COUNT(*) AS employee_count
FROM employees
GROUP BY department
WHERE salary>40000
HAVING employee_count>1
ORDER BY employee_count DESC;

8.SELECT department,MAX(salary) AS max_salary,MIN(salary) AS min_salary,COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING max_salary>55000
ORDER BY max_salary DESC;

9.SELECT department,ROUND(AVG(salary),2) AS avg_salary
FROM employees
GROUP BY department
HAVING avg_salary>(
    SELECT AVG(salary)
    FROM employees
)
ORDER BY avg_salary DESC;

10.SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
   SELECT MAX(salary)
   FROM employees
);