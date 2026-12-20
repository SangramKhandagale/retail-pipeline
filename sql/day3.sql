1.SELECT e.name,d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id=d.dept_id;

2.SELECT d.dept_id,d.dept_name
FROM departments d
LEFT JOIN employees e
ON d.dept_id=e.dept_id
WHERE e.emp_id IS NULL;

3.SELECT d.dept_name,COUNT(e.emp_id) AS employee_count,ROUND(AVG(salary),2) AS avg_salary
FROM departments d
LEFT JOIN employees e
ON d.dept_id=e.dept_id
GROUP BY d.dept_name
HAVING employee_count>2;

4.SELECT name,salary
FROM employees
WHERE salary>(
    SELECT AVG(salary)
    FROM employees
)

5.SELECT
    e.name,
    e.dept_id,
    e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.dept_id = e.dept_id
);

6.SELECT e.name,SUM(s.amount) AS sales_amount
FROM employees e 
INNER JOIN sales s
ON e.emp_id=s.emp_id
GROUP BY e.name,e.emp_id
ORDER BY sales_amount DESC;

7.WITH monthly_sales AS (
    SELECT
    FORMAT_DATE('%Y-%m',sale_date) AS month,
    SUM(amount) AS monthly_sale
    FROM sales
    GROUP BY month
)

SELECT month,monthly_sale
FROM monthly_sales
WHERE monthly_sale>(
    SELECT AVG(monthly_sale)
    FROM monthly_sales
);

8.SELECT name,
         dept_id,
         salary,
         DENSE_RANK() OVER (
            PARTITION BY dept_id
            ORDER BY salary DESC
         ) AS salary_rank
         FROM employees;

9.SELECT emp_id,sale_date,amount,
LAG(amount) OVER (
    PARTITION BY emp_id
    ORDER BY sale_date
) AS previous_sales
FROM sales
ORDER BY emp_id

10.SELECT 
      sale_id,
      sale_date,
      amount,
      SUM(amount) OVER (
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
      ) AS running_total
FROM sales
ORDER BY sale_date;