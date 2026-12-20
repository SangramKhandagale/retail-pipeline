1.SELECT name,salary,
DENSE_RANK() OVER (
    ORDER BY salary DESC
) AS salary_rank
FROM employees
WHERE salary_rank=2;

2.SELECT name,salary,
DENSE_RANK() OVER(
    PARTITION BY dept_id
    ORDER BY salary DESC
) AS salary_rank
FROM employees
WHERE salary_rank<3;

3.SELECT e.name,m.name
FROM employees e
LEFT JOIN employees m
ON e.manager_id=e.emp_id;

4.WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(sale_date, '%Y-%m') AS month,
        SUM(amount) AS monthly_sale
    FROM sales
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
),

previous_sales AS (
    SELECT
        month,
        monthly_sale,
        LAG(monthly_sale) OVER (
            ORDER BY month
        ) AS prev_month_sale
    FROM monthly_sales
)

SELECT
    month,
    monthly_sale,
    prev_month_sale,
    ROUND(
        (monthly_sale - prev_month_sale)
        / prev_month_sale * 100,
        2
    ) AS perc_change
FROM previous_sales;

15.SELECT
    sale_id,
    emp_id,
    amount,
    ROUND(
        amount * 100.0 / SUM(amount) OVER (),
        2
    ) AS perc_share
FROM sales;

16.WITH dept_avg AS (
    SELECT
        d.dept_name AS name,
        AVG(e.salary) AS dept_salary
    FROM employees e
    INNER JOIN departments d
        ON e.dept_id = d.dept_id
    GROUP BY d.dept_name
)

SELECT name, ROUND(dept_salary, 2) AS dept_salary
FROM dept_avg
WHERE dept_salary > (
    SELECT AVG(salary)
    FROM employees
);

17.SELECT DISTINCT
    e1.name,
    e1.dept_id,
    e1.salary
FROM employees e1
INNER JOIN employees e2
    ON e1.dept_id = e2.dept_id
    AND e1.salary = e2.salary
    AND e1.emp_id <> e2.emp_id;

18.SELECT
    e.emp_id,
    e.name,
    COUNT(DISTINCT DATE_FORMAT(s.sale_date, '%Y-%m')) AS months_count
FROM employees e
INNER JOIN sales s
    ON e.emp_id = s.emp_id
GROUP BY e.emp_id, e.name
HAVING COUNT(DISTINCT DATE_FORMAT(s.sale_date, '%Y-%m')) >= 3;

19.SELECT
    emp_id,
    sale_id,
    sale_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY emp_id
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM sales
ORDER BY emp_id, sale_date;

20.SELECT name,dept_id,salary,
RANK() OVER (
    PARTITION BY dept_id
    ORDER BY salary DESC
) AS salary_rank
FROM employees
QUALIFY salary_rank=1;