1.SELECT customer, address.city
FROM orders;

2.SELECT order_id, ARRAY_LENGTH(items) AS item_count
FROM orders;

3.SELECT order_id, customer, item
FROM orders, UNNEST(items) AS item;

4.SELECT item, COUNT(*) AS times_ordered
FROM orders, UNNEST(items) AS item
GROUP BY item
ORDER BY times_ordered DESC;

5.SELECT order_id, items[OFFSET(0)] AS first_item
FROM orders;

