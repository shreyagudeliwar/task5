-- SQL Joins Lesson: Customers & Orders

-- 1. Create Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 2. Insert Sample Data
INSERT INTO customers (customer_id, customer_name, city) VALUES
(1, 'Amit', 'Delhi'),
(2, 'Riya', 'Mumbai'),
(3, 'Prem', 'Chennai'),
(4, 'John', 'Bangalore');

INSERT INTO orders (order_id, customer_id, product, amount) VALUES
(101, 1, 'Laptop', 55000),
(102, 1, 'Mouse', 700),
(103, 3, 'Keyboard', 1500),
(104, 5, 'Monitor', 9000);

-- 3. INNER JOIN
SELECT customers.customer_id, customer_name, product, amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- 4. LEFT JOIN
SELECT customers.customer_id, customer_name, product, amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

-- 5. RIGHT JOIN (MySQL only)
SELECT customers.customer_id, customer_name, product, amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;

-- 6. FULL OUTER JOIN (via UNION)
SELECT customers.customer_id, customer_name, product, amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id

UNION

SELECT customers.customer_id, customer_name, product, amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;
