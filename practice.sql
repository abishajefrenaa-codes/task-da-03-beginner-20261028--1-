-- Synthetic data only. Use a local practice SQLite database.
CREATE TABLE products(id INTEGER PRIMARY KEY,name TEXT,price REAL);
CREATE TABLE orders(id INTEGER PRIMARY KEY,region TEXT,total_amount REAL);
CREATE TABLE customers(id INTEGER PRIMARY KEY,name TEXT,total_spent REAL);
INSERT INTO products VALUES(1,'Sample book',600),(2,'Sample pen',100),(3,'Sample bag',1200);
INSERT INTO orders VALUES(1,'West',1000),(2,'East',700),(3,'West',300);
INSERT INTO customers VALUES(1,'Sample A',900),(2,'Sample B',1800);
-- Write the five answers below.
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
