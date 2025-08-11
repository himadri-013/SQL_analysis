-- =============================
-- Pizza Sales Analysis Queries
-- =============================

-- 1. Top 10 best-selling pizzas by quantity
SELECT pt.name AS pizza_name,
       SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_quantity DESC
LIMIT 10;

-- 2. Top 10 best-selling pizzas by revenue
SELECT pt.name AS pizza_name,
       ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_revenue DESC
LIMIT 10;

-- 3. Daily revenue trend
SELECT o.date,
       ROUND(SUM(od.quantity * p.price), 2) AS daily_revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY o.date
ORDER BY o.date;

-- 4. Busiest order day (by number of orders)
SELECT date,
       COUNT(order_id) AS orders_count
FROM orders
GROUP BY date
ORDER BY orders_count DESC
LIMIT 1;

-- 5. Average order value
SELECT ROUND(AVG(order_total), 2) AS avg_order_value
FROM (
    SELECT o.order_id,
           SUM(od.quantity * p.price) AS order_total
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas p ON od.pizza_id = p.pizza_id
    GROUP BY o.order_id
);

-- 6. Most popular pizza category (by quantity sold)
SELECT pt.category,
       SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_quantity DESC
LIMIT 1;

-- 7. Revenue by pizza category
SELECT pt.category,
       ROUND(SUM(od.quantity * p.price), 2) AS category_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY category_revenue DESC;

-- 8. Monthly sales trend (by revenue)
SELECT STRFTIME('%Y-%m', o.date) AS month,
       ROUND(SUM(od.quantity * p.price), 2) AS monthly_revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY month
ORDER BY month;

-- 9. Orders per customer (if customer_id exists)
-- Uncomment this block if customer_id is present in 'orders' table
-- SELECT customer_id,
--        COUNT(order_id) AS total_orders
-- FROM orders
-- GROUP BY customer_id
-- ORDER BY total_orders DESC;

-- 10. Highest price pizza
SELECT pt.name AS pizza_name,
       p.price
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
ORDER BY p.price DESC
LIMIT 1;