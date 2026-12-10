-- Week 1, Topic 1: JOINs (made-up data)
-- customers(id, name)  |  orders(id, customer_id, amount)

-- INNER JOIN: only matching rows
SELECT c.name, o.amount
FROM customers c
INNER JOIN orders o ON o.customer_id = c.id;

-- LEFT JOIN: all customers, even without orders
SELECT c.name, o.amount
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id;

-- Find missing rows (in customers but not in orders)
SELECT c.*
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
WHERE o.id IS NULL;
