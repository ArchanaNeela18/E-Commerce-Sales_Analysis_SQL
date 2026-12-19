# E-Commerce Sales Analysis using SQL

## 📌 Project Overview
This project analyzes sales data for a small E-Commerce store using SQL (MySQL). The goal is to answer real business questions that a Manager, Data Analyst, or SQL Developer faces daily in a company — like how much revenue was generated, which city performs best, which product sells most, and who are the high-value customers.

I built this project from scratch — from database design, data insertion, to writing 15 business queries. This is not a tutorial copy-paste; every query solves a specific business problem.

**Live Demo:** Run the `ecommerce_project.sql` file on DB Fiddle (Select MySQL 8.0) or MySQL Workbench.

---

## 🎯 Business Problem
An E-Commerce startup in Hyderabad has customer, product, and order data in 3 different tables, but they don't know:
1. How much total revenue did we earn?
2. Which city is giving us maximum revenue?
3. Which product should we stock more?
4. Who are our VIP customers?
5. Which products are not selling at all and are dead stock?

**Solution:** I designed a relational database and wrote SQL queries to generate clear, actionable reports for the business team.

---

## 🗄️ Database Design

I created 3 normalized tables to avoid data duplication and maintain data integrity:

### 1. customers Table
- customer_id (INT, PRIMARY KEY) - Unique ID for each customer
- name (VARCHAR 50) - Customer Name
- city (VARCHAR 50) - City for city-wise analysis
- signup_date (DATE) - When customer joined

### 2. products Table
- product_id (INT, PRIMARY KEY) - Unique ID for each product
- product_name (VARCHAR 50) - Example: Mobile, Laptop
- category (VARCHAR 30) - Electronics, Grocery, Home
- price (INT) - Price per unit in Rs

### 3. orders Table
- order_id (INT, PRIMARY KEY) - Unique ID for each order
- customer_id (INT, FOREIGN KEY) - Links to customers table
- product_id (INT, FOREIGN KEY) - Links to products table
- quantity (INT) - Units ordered
- order_date (DATE) - Date of order

**Relationship:** One Customer can place Many Orders (1-to-Many). One Product can appear in Many Orders (1-to-Many). Connected using Primary Key - Foreign Key.

**Dataset Size:** 6 Customers, 5 Products, 10 Orders

---

## 📊 Key Business Insights (Results)

Total Revenue: Rs 1,49,250 - Total money earned from all orders
Total Orders: 10 Orders - Total transactions in December 2026
Top Revenue City: Hyderabad - Hyderabad customers spend the most, focus marketing here
Top Selling Product by Revenue: Laptop (Rs 90,000) - High-value product, keep in stock
Top Selling Product by Quantity: Biryani Masala (5 units) - High-demand low-price product
Most Active Customer: Rahul (3 orders) - Loyal customer, give retention offer
2nd Highest Priced Product: Mobile (Rs 15,000) - Premium product segment
VIP Customers (Spent more than Rs 20,000): Priya, Vamshi, Rahul - Target for premium membership

**My Recommendation as Analyst:** Company should run a special offer in Hyderabad for Mobile and Laptop, and give a loyalty discount to Rahul, Priya, and Vamshi to retain them.

---

## 🧠 SQL Concepts Demonstrated

This project covers 90 percent of what is asked in Fresher SQL Developer / Data Analyst interviews in Hyderabad:

- Basic: SELECT, WHERE, ORDER BY, LIMIT, DISTINCT
- Joins: INNER JOIN (3-table Join), LEFT JOIN
- Aggregation: SUM(), COUNT(), GROUP BY, HAVING
- Advanced: Subqueries, Window Function RANK(), OFFSET
- Database Design: Primary Key, Foreign Key, Data Integrity, Normalization

---

## 📂 Files in this Repository

- ecommerce_project.sql - Complete code: Table Creation + Sample Data + 15 Analysis Queries with detailed comments
- README.md - Project Documentation (This file)

---

## ▶️ How to Run This Project

1. Go to dbfiddle.uk
2. Select MySQL 8.0 from dropdown
3. Copy-paste entire code from ecommerce_project.sql
4. Click RUN
5. You will see tables created and query results

OR use MySQL Workbench on your laptop - Create new schema ecommerce_db and run the file.

---

## 🚀 Future Improvements

If I get more data, I would add:
1. Month-wise sales trend analysis
2. Category-wise revenue (Electronics vs Grocery)
3. Customer Retention - Which customers came back?
4. Power BI Dashboard for visual reporting
5. Stored Procedures for daily sales report

---

## 🛠️ Tools Used
- SQL, MySQL 8.0
- DB Fiddle (Online SQL Editor)
- GitHub for Version Control
- VS Code for writing code

---

## 👩‍💻 Author
Archana Neela
B.Tech IT, Anurag University, Hyderabad | CGPA: 8.52
Skills: SQL, MySQL, Python, C, Java, DBMS, HTML/CSS
Looking for: SQL Developer / Data Analyst Role in Hyderabad (4-5 LPA)
Email: archananeela18@gmail.com
