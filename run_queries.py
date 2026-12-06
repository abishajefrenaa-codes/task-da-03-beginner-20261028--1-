import sqlite3

conn = sqlite3.connect("practice.db")
cursor = conn.cursor()

queries = [
    "SELECT * FROM products WHERE price > 500",
    "SELECT COUNT(*) FROM orders WHERE region = 'West'",
    "SELECT SUM(total_amount) FROM orders",
    "SELECT * FROM customers ORDER BY total_spent DESC",
    "SELECT AVG(price) FROM products"
]

for i, query in enumerate(queries, 1):
    print(f"\nQuery {i}:")
    cursor.execute(query)
    print(cursor.fetchall())

conn.close()