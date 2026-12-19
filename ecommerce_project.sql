-- =================================================
-- PROJECT: E-Commerce Sales Analysis using SQL
-- Author: Archana Neela | B.Tech IT, Anurag University
-- Database: MySQL 8.0
-- Total Revenue Found: Rs 1,49,250
-- =================================================

-- PART 1: CREATE TABLES
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(50),
  city VARCHAR(50),
  signup_date DATE
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(50),
  category VARCHAR(30),
  price INT
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  quantity INT,
  order_date DATE,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- PART 2: INSERT SAMPLE DATA
INSERT INTO customers VALUES
(1, 'Rahul', 'Hyderabad', '2026-01-05'),
(2, 'Priya', 'Kamareddy', '2026-01-10'),
(3, 'Sai', 'Hyderabad', '2026-02-01'),
(4, 'Anitha', 'Warangal', '2026-02-15'),
(5, 'Vamshi', 'Hyderabad', '2026-03-01'),
(6, 'Archana', 'Hyderabad', '2026-03-10');

INSERT INTO products VALUES
(101, 'Mobile', 'Electronics', 15000),
(102, 'Laptop', 'Electronics', 45000),
(103, 'Headphones', 'Electronics', 2000),
(104, 'Biryani Masala', 'Grocery', 250),
(105, 'Mixer Grinder', 'Home', 3500);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-12-01'),
(1002, 2, 102, 1, '2026-12-02'),
(1003, 1, 103, 2, '2026-12-03'),
(1004, 3, 101, 1, '2026-12-05'),
(1005, 4, 105, 1, '2026-12-06'),
(1006, 5, 102, 1, '2026-12-07'),
(1007, 2, 101, 1, '2026-12-08'),
(1008, 6, 104, 5, '2026-12-09'),
(1009, 3, 103, 1, '2026-12-10'),
(1010, 1, 105, 1, '2026-12-11');

-- PART 3: ANALYSIS QUERIES

-- Q1: Show all customers
SELECT * FROM customers;

-- Q2: Customers from Hyderabad
SELECT * FROM customers WHERE city = 'Hyderabad';

-- Q3: Products with price > 5000
SELECT * FROM products WHERE price > 5000;

-- Q4: Orders sorted by latest first
SELECT * FROM orders ORDER BY order_date DESC;

-- Q5: Total number of orders
SELECT COUNT(*) AS total_orders FROM orders;

-- Q6: Order details with customer + product name (JOINS)
SELECT o.order_id, c.name AS customer, p.product_name, p.price, o.quantity, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- Q7: Total Revenue
SELECT SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- Q8: Revenue by City
SELECT c.city, SUM(p.price * o.quantity) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Q9: Top Selling Product
SELECT p.product_name, SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Q10: Orders per customer
SELECT c.name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC;

-- Q11: 2nd Highest Priced Product
SELECT * FROM products ORDER BY price DESC LIMIT 1 OFFSET 1;

-- Q12: Customers who spent > 20000
SELECT c.name, SUM(p.price * o.quantity) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name
HAVING total_spent > 20000
ORDER BY total_spent DESC;

-- Q13: Rank customers by spending (Window Function)
SELECT c.name, SUM(p.price * o.quantity) AS total_spent,
RANK() OVER (ORDER BY SUM(p.price * o.quantity) DESC) AS spending_rank
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name;

-- Q14: Products never ordered
SELECT p.product_name
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.order_id IS NULL;

-- Q15: Top customer using Subquery
SELECT name, city FROM customers
WHERE customer_id = (
  SELECT customer_id FROM orders GROUP BY customer_id ORDER BY COUNT(*) DESC LIMIT 1
);
