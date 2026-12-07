# Milestone 4: Five Basic SQL Questions - Report

Database: `practice.db` (created by running `practice.sql`, SQLite)
Queries were run using `run_queries.py` (Python `sqlite3`).

---

## Q1: Find products priced above 500

```sql
SELECT *
FROM products
WHERE price > 500;
```

**Output:**

| id | name        | price  |
|----|-------------|--------|
| 1  | Sample book | 600.0  |
| 3  | Sample bag  | 1200.0 |

**Observation:** 2 products are priced above 500 (Sample book and Sample bag). `WHERE` filters rows before they are returned.

---

## Q2: Count West orders

```sql
SELECT COUNT(*) AS west_order_count
FROM orders
WHERE region = 'West';
```

**Output:**

| west_order_count |
|------------------|
| 2                |

**Observation:** There are 2 orders from the West region. `COUNT(*)` counts the rows that pass the `WHERE` filter.

---

## Q3: Calculate total order revenue

```sql
SELECT SUM(total_amount) AS total_revenue
FROM orders;
```

**Output:**

| total_revenue |
|---------------|
| 2000.0        |

**Observation:** Total revenue from all orders is 2000.0. `SUM` adds up the `total_amount` column across all orders.

---

## Q4: List customers by spending (highest first)

```sql
SELECT *
FROM customers
ORDER BY total_spent DESC;
```

**Output:**

| id | name     | total_spent |
|----|----------|-------------|
| 2  | Sample B | 1800.0      |
| 1  | Sample A | 900.0       |

**Observation:** Sample B is the top spender (1800.0), and Sample A is next (900.0). `ORDER BY ... DESC` sorts from highest to lowest. The `total_spent` values add up to 2700.0, which is different from the order revenue in Q3 (2000.0), so the two tables are not fully consistent in this practice data.

---

## Q5: Calculate average product price

```sql
SELECT AVG(price) AS average_product_price
FROM products;
```

**Output:**

| average_product_price |
|-----------------------|
| 633.3333333333334     |

**Observation:** The average product price is about 633.33. It is pulled up by the 1200.0 bag. `AVG` returns a decimal, and it can be rounded with `ROUND(AVG(price), 2)` to get 633.33.

---

## Summary

| Query | Concept used          | Result            |
|-------|-----------------------|-------------------|
| Q1    | `WHERE` filter        | 2 products        |
| Q2    | `COUNT` + `WHERE`     | 2 West orders     |
| Q3    | `SUM`                 | 2000.0            |
| Q4    | `ORDER BY ... DESC`   | Sample B on top   |
| Q5    | `AVG`                 | 633.33            |
