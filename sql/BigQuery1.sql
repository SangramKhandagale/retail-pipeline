1.SELECT p.brand,
SUM(oi.sale_price) AS revenue
FROM `bigquery-public-data.thelook_ecommerce.products` p
JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
ON p.id=oi.product_id
GROUP BY p.brand
ORDER BY revenue DESC
LIMIT 10;

2.
SELECT
    p.category,
    COUNT(oi.id) AS total_items,
    COUNTIF(oi.status = 'Returned') AS returned_items,
    ROUND(
        SAFE_DIVIDE(
            COUNTIF(oi.status = 'Returned'),
            COUNT(oi.id)
        ) * 100,
        2
    ) AS return_percentage

FROM `bigquery-public-data.thelook_ecommerce.order_items` oi

JOIN `bigquery-public-data.thelook_ecommerce.products` p
    ON oi.product_id = p.id

GROUP BY p.category
ORDER BY return_percentage DESC;

3.WITH user_spend AS(
    SELECT oi.user_id AS user,
    SUM(oi.sale_price) AS user_expense,
    FROM `bigquery-public-data.thelook_ecommerce.order_items`
    GROUP BY oi.user_id
)

SELECT user,user_expense
FROM user_spend
WHERE user_spend>(
    SELECT AVG(oi.sale_price)
    FROM `bigquery-public-data.thelook_ecommerce.order_items`
    )
ORDER BY user_expense DESC;

4.
WITH department_profit AS (
    SELECT
        p.department,
        SUM(oi.sale_price - p.cost) AS profit
    FROM `bigquery-public-data.thelook_ecommerce.products` p
    JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
        ON p.id = oi.product_id
    GROUP BY p.department
)

SELECT
    department,
    profit,
    ROUND(
        SAFE_DIVIDE(
            profit,
            SUM(profit) OVER ()
        ) * 100,
        2
    ) AS profit_share_percentage
FROM department_profit
ORDER BY profit DESC;

5.
WITH revenue_table AS (
    SELECT
        p.id,
        p.name,
        p.category,
        SUM(oi.sale_price) AS revenue
    FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
    JOIN `bigquery-public-data.thelook_ecommerce.products` p
        ON p.id = oi.product_id
    GROUP BY p.id, p.name, p.category
),

ranked_products AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY revenue DESC
        ) AS product_rank
    FROM revenue_table
)

SELECT
    category,
    name,
    revenue,
    product_rank
FROM ranked_products
WHERE product_rank <= 3
ORDER BY category, product_rank;
