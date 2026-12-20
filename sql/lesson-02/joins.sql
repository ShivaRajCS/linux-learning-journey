-- SQL Lesson 02: JOIN Operations

-- Create customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT
);

-- Create orders table
CREATE TABLE IF NOT EXISTS orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    amount REAL,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

-- Insert sample customers
INSERT OR IGNORE INTO customers VALUES
(1, 'Rahul', 'Bangalore'),
(2, 'Priya', 'Mysore'),
(3, 'Sneha', 'Chennai');

-- Insert sample orders
INSERT OR IGNORE INTO orders VALUES
(101, 1, 500),
(102, 2, 800),
(103, 1, 300);

-- INNER JOIN: Show matching records
SELECT customers.name, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- LEFT JOIN: Show all customers
SELECT customers.name, customers.city,
       orders.order_id, orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

-- Find customers without orders
SELECT customers.name, customers.city
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;
