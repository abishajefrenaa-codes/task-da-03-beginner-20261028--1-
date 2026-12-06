-- Q1: Find products priced above 500

SELECT *
FROM products
WHERE price > 500;
-- Q2: Count West orders

SELECT COUNT(*) AS west_order_count
FROM orders
WHERE region = 'West';
-- Q3: Calculate total order revenue

SELECT SUM(total_amount) AS total_revenue
FROM orders;
-- Q4: List customers by spending

SELECT *
FROM customers
ORDER BY total_spent DESC;
-- Q5: Calculate average product price

SELECT AVG(price) AS average_product_price
FROM products;
