📊 SQL Data Analysis Project — Project 1

📌 Project Overview

This project demonstrates SQL Server queries for customer and order data analysis.

The project covers SQL concepts ranging from basic data retrieval to advanced analytical queries, including:

- Basic "SELECT" queries
- Filtering with "WHERE"
- Sorting with "ORDER BY"
- Aggregation functions
- "GROUP BY" and "HAVING"
- "JOIN" operations
- Date and time analysis
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- Ranking
- Customer purchasing behavior
- Revenue and sales analysis

The goal of this project is to practice SQL skills that are commonly required in Data Analytics and Business Intelligence roles.

---

🗂️ Database Structure

The project uses a database named:

project1

The analysis is performed primarily on two tables:

1. "customers"

Contains customer-related information.

Typical columns include:

Column| Description
"customer_id"| Unique ID of the customer
"customer_name"| Name of the customer
"city"| Customer's city

2. "orders"

Contains information about customer orders.

Typical columns include:

Column| Description
"order_id"| Unique ID of the order
"customer_id"| ID of the customer who placed the order
"product_name"| Name of the product
"category"| Product category
"quantity"| Quantity purchased
"price"| Price of the product
"order_date"| Date when the order was placed

Relationship

The two tables are connected using:

customers.customer_id
        │
        │
        ▼
orders.customer_id

This relationship allows customer information to be combined with order information using SQL "JOIN".

---

🔹 SQL Topics Covered

1. Basic Queries

The project starts with fundamental SQL queries such as:

- Selecting all customers
- Selecting all orders
- Filtering customers by city
- Finding orders above a particular price
- Sorting orders by price
- Selecting customers from multiple cities
- Counting customers and orders
- Finding distinct categories
- Selecting the latest orders
- Filtering orders based on quantity

Example:

SELECT *
FROM customers
WHERE city = 'Pune';

This query retrieves all customers located in Pune.

---

🔹 2. Sorting and Filtering

The project demonstrates the use of:

- "WHERE"
- "IN"
- "OR"
- ">"
- "ORDER BY"
- "DESC"

Example:

SELECT *
FROM customers
WHERE city IN ('Mumbai', 'Pune', 'Delhi')
ORDER BY city DESC;

This retrieves customers from Mumbai, Pune, and Delhi and sorts the results by city in descending order.

---

🔹 3. Aggregate Functions

The project uses important SQL aggregate functions:

- "COUNT()"
- "SUM()"
- "AVG()"
- "MAX()"
- "MIN()"

Examples include:

Total Orders

SELECT COUNT(*) AS Total_Orders
FROM orders;

Total Revenue

SELECT SUM(price * quantity) AS Total_Revenue
FROM orders;

Average Price

SELECT AVG(price) AS Average_Price
FROM orders;

These functions are useful for calculating business metrics and KPIs.

---

🔹 4. GROUP BY Analysis

"GROUP BY" is used to perform category-wise, product-wise, customer-wise, and city-wise analysis.

Examples include:

- Revenue per product
- Revenue per category
- Quantity sold per category
- Highest price per category
- Lowest price per category
- Maximum order value per category
- Minimum order value per category

Example:

SELECT category,
       SUM(price * quantity) AS total_revenue
FROM orders
GROUP BY category;

---

🔹 5. JOIN Operations

The project demonstrates how to combine data from the "customers" and "orders" tables.

Customer Names with Orders

SELECT c.customer_name,
       o.product_name
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

Total Revenue by City

SELECT c.city,
       SUM(o.quantity * o.price) AS Total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city;

Customers With No Orders

A "LEFT JOIN" is used to identify customers who have never placed an order:

SELECT c.customer_name,
       o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

---

🔹 6. Date and Time Analysis

The project also includes date-based analysis.

Orders Per Month

SELECT FORMAT(order_date, 'yyyy-MM') AS Month,
       COUNT(*) AS total_order
FROM orders
GROUP BY FORMAT(order_date, 'yyyy-MM');

Revenue Per Month

SELECT FORMAT(order_date, 'yyyy-MM') AS Month,
       SUM(price * quantity) AS Total_revenue
FROM orders
GROUP BY FORMAT(order_date, 'yyyy-MM');

Orders in the Last 30 Days

SELECT *
FROM Orders
WHERE order_date >= DATEADD(DAY, -30, GETDATE());

These queries can be useful for monthly sales reporting and recent-order analysis.

---

🔹 7. Advanced SQL Queries

The project includes several advanced analytical problems.

Top 5 Customers by Revenue

SELECT TOP 5
       c.customer_name,
       SUM(o.price * o.quantity) AS Total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY Total_revenue DESC;

This identifies the customers generating the highest revenue.

---

Repeat Customers

SELECT customer_id,
       COUNT(*) AS Total_order
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;

This identifies customers who have placed more than one order.

---

Most Popular Product

SELECT TOP 1
       product_name,
       COUNT(*) AS Total_order
FROM orders
GROUP BY product_name
ORDER BY Total_order DESC;

---

Highest Selling Category

SELECT TOP 1
       category,
       SUM(quantity) AS Total_qty
FROM orders
GROUP BY category
ORDER BY Total_qty DESC;

---

Lowest Selling Category

SELECT TOP 1
       category,
       SUM(quantity) AS total_qty
FROM orders
GROUP BY category
ORDER BY total_qty ASC;

---

🔹 8. Finding the Second Highest Price

The project demonstrates two approaches.

Using a Subquery

SELECT MAX(price) AS highest_price
FROM orders
WHERE price < (
    SELECT MAX(price)
    FROM orders
);

Using "DENSE_RANK()"

SELECT price
FROM (
    SELECT price,
           DENSE_RANK() OVER (ORDER BY price DESC) AS rnk
    FROM orders
) t
WHERE rnk = 2;

The second approach is particularly useful for understanding SQL window functions.

---

🔹 9. Customers Spending Above Average

The project compares customer revenue against the average order value.

SELECT c.customer_name,
       SUM(o.price * o.quantity) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY customer_name
HAVING SUM(o.price * o.quantity) >
       (SELECT AVG(price * quantity)
        FROM orders);

This demonstrates the use of a subquery inside a "HAVING" clause.

«Note: This compares total customer revenue with the average value of an individual order. If the goal is to compare customers against the average customer spend, the query should first calculate revenue per customer and then average those customer totals.»

---

🔹 10. Category-Wise Ranking

The project uses the "RANK()" window function to rank categories based on revenue.

SELECT category,
       SUM(price * quantity) AS total_revenue,
       RANK() OVER (
           ORDER BY SUM(price * quantity) DESC
       ) AS revenu_rnk
FROM orders
GROUP BY category;

This helps identify the highest and lowest revenue-generating categories.

---

🔹 11. Customer Purchase Frequency Analysis

A Common Table Expression ("CTE") and the "LAG()" window function are used to calculate the average number of days between customer purchases.

WITH cte AS (
    SELECT
        customer_id,
        order_date,
        LAG(order_date) OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC
        ) AS prev_date
    FROM orders
)
SELECT
    customer_id,
    AVG(DATEDIFF(DAY, prev_date, order_date)) AS avg_gap_date
FROM cte
WHERE prev_date IS NOT NULL
GROUP BY customer_id;

This type of analysis can help understand:

- Customer purchase frequency
- Repeat purchasing behavior
- Customer engagement
- Potential customer retention patterns

---

🧠 Key SQL Concepts Practiced

SQL Concept| Application
"SELECT"| Retrieve data
"WHERE"| Filter records
"ORDER BY"| Sort results
"TOP"| Limit results
"DISTINCT"| Find unique values
"COUNT()"| Count records
"SUM()"| Calculate revenue/quantity
"AVG()"| Calculate averages
"MAX()"| Find maximum values
"MIN()"| Find minimum values
"GROUP BY"| Group data
"HAVING"| Filter grouped data
"INNER JOIN"| Combine related records
"LEFT JOIN"| Find unmatched records
Subqueries| Perform nested analysis
CTE| Structure complex queries
"RANK()"| Rank records
"DENSE_RANK()"| Rank without gaps
"LAG()"| Compare previous records
"DATEDIFF()"| Calculate date differences
"DATEADD()"| Perform date calculations
"FORMAT()"| Format dates

---

📈 Business Questions Answered

This project can answer several practical business questions:

1. How many customers do we have?
2. How many orders have been placed?
3. Which customers are from Pune, Mumbai, or Delhi?
4. Which orders have a price greater than 2000?
5. What are the latest orders?
6. Which customers have never placed an order?
7. What is the total revenue per city?
8. What is the average product price by category?
9. Which products generate the most revenue?
10. Which category sells the highest quantity?
11. Which category generates the highest revenue?
12. Who are the top 5 customers by revenue?
13. Which customers are repeat customers?
14. What is the most popular product?
15. What is the second-highest product price?
16. Which customers spend more than the average order value?
17. How do categories rank based on revenue?
18. How frequently do customers make purchases?
19. What is the monthly order volume?
20. What is the monthly revenue?

---

🛠️ Technologies Used

- Microsoft SQL Server
- T-SQL
- Relational Database Concepts
- SQL Aggregations
- Joins
- Subqueries
- CTEs
- Window Functions
- Date and Time Functions

---

▶️ How to Run the Project

Step 1: Create the Database

CREATE DATABASE project1;

Step 2: Select the Database

USE project1;

Step 3: Create/Import Tables

Make sure the following tables are available:

customers
orders

Step 4: Insert Data

Insert customer and order records into the respective tables.

Step 5: Execute the Queries

Run the SQL queries section by section in SQL Server Management Studio (SSMS) or another compatible SQL Server environment.

---

📁 Suggested Project Structure

project1/
│
├── README.md
│
├── project1.sql
│
├── data/
│   ├── customers.csv
│   └── orders.csv
│
└── screenshots/
    ├── customer_analysis.png
    ├── revenue_analysis.png
    └── category_analysis.png

---

🎯 Learning Objectives

By completing this project, you will practice:

- Writing SQL queries from basic to advanced level
- Working with relational tables
- Joining multiple tables
- Performing business-oriented data analysis
- Calculating revenue and sales metrics
- Analyzing customer behavior
- Working with dates
- Using subqueries and CTEs
- Using SQL window functions
- Ranking business results

---

🔍 Possible Future Improvements

The project can be extended with additional analysis such as:

- Customer Lifetime Value (CLV)
- Monthly revenue growth
- Year-over-year revenue comparison
- Customer retention analysis
- Customer segmentation
- RFM analysis
- Best-selling products by month
- Revenue contribution percentage
- Running total of revenue
- Moving average revenue
- Month-over-month growth
- Top 3 products within each category
- Customer purchase frequency
- First and latest purchase date
- Dormant customers
- Sales dashboard using Power BI

---

👨‍💻 Project Purpose

This project is designed as a SQL Data Analytics practice project and demonstrates the ability to transform raw customer and order data into meaningful business insights using SQL.

It is suitable for practicing SQL concepts for:

- Data Analyst
- Business Analyst
- SQL Developer
- BI Analyst
- Junior Data Scientist

---

⭐ Skills Demonstrated

SQL | T-SQL | SQL Server | Data Analysis | Data Cleaning | Aggregation | Joins | Subqueries | CTEs | Window Functions | Customer Analysis | Sales Analysis | Revenue Analysis | Date Analysis# ecommerce-analyze
