create database project1

use project1;

/*---------------------🔷 🔹 BASIC QUERIES ------------- */

--select all customers
select * from customers;

--select all orders from orders table
select * from orders;

--select all customers from Pune
select * from customers
where city = 'Pune';

--find orders above 2000
select * from orders
where price > 2000;

--Orders sorted by price (high to low)
select * from orders
order by price desc;

--select all customers from mumbai or pune
select * from customers
where city ='Mumbai' or city = 'Pune'
order by city;

-- Total number of orders
select COUNT(*) AS Total_Orders
from orders;

--Total number of customers
select COUNT(customer_id) as Total_customers
from customers;

--Distinct categories
select Distinct category from orders;

--Orders sorted by price (high to low)
select * from orders
order by price desc;

--Top 5 latest orders
select TOP 5 * from orders
order by order_date desc;

--select customers from mumbai,pune,delhi
select * from customers
where city in('Mumbai','Pune','Delhi')
order by city desc;

--Orders with quantity > 3
select * from orders
where quantity > 3;

/*================================= JOIN ===========================*/
--total customers and orders in each city
select c.city,
count(c.customer_id) AS Total_customer,
COUNT(o.order_id) AS Total_orders
from customers c join orders o
on c.customer_id = o.customer_id
group by c.city;

--Customer names with orders
select c.customer_name,o.product_name
from customers c join orders o
on c.customer_id = o.customer_id;

--customer of city with orders
select c.city,o.order_id
from customers c join orders o
on c.customer_id = o.customer_id;

--Total Revenue per city
select c.city, sum(o.quantity * o.price) as Total_revenue
from customers c join orders o
on c.customer_id = o.customer_id
group by c.city

--Average price per category
select category,AVG(price) as average_price
from orders
group by category

--customers with no orders
select c.customer_name,o.order_id
from customers c left join orders o
on c.customer_id = o.customer_id
where o.order_id IS NULL;

/*===================== Aggregations functions ===================*/

-- calculate the total revenue per product
select product_name,sum(quantity * price) as total_revenue
from orders
group by product_name;

--get the latest order placed by each customer
select customer_id,MAX(order_date) as latest_order_date
from  orders
group by customer_id

--Total quantity sold per category
select category,sum(quantity) as Total_qty
from orders
group by category

-- Total revenue per category
select category,sum(price*quantity) as total_revenue
from orders
group by category

--highest price per category
select category,MAX(price) as highest_price
from orders
group by category

--lowest price per category
select category,MIN(price) AS lowest_price
from orders
group by category

--Maxium order value per category
select category,MAX(price*quantity) AS Max_order
from orders
group by category

--Minimum order value per category
select category,MIN(price*quantity) AS Min_order
from orders
group by category

/*================ DATE AND TIME ANALYSIS ================= */
--orders per month
SELECT FORMAT(order_date,'yyyy-MM') AS Month,
	   COUNT(*) AS total_order
FROM orders
GROUP BY FORMAT(order_date,'yyyy-MM');

--Revenue per month
SELECT FORMAT(order_date,'yyyy-MM') AS Month,
	   SUM(price * quantity) AS Total_revenue
FROM orders
GROUP BY FORMAT(order_date,'yyyy-MM');

select * from orders

update orders set order_date = '12-04-2026' where order_id = 10

-- orders in last 30 days
SELECT * 
FROM Orders 
WHERE order_date >= DATEADD(DAY, -30, GETDATE());

/*============================ ADVANCED QUERIES ======================= */
-- Top 5 customers by revenue
select top 5 c.customer_name,
	   SUM(o.price * o.quantity) AS Total_revenue
from customers c join orders o
on c.customer_id = o.customer_id
group by c.customer_name
order by Total_revenue desc;

--Repeat customers
select customer_id,
	   COUNT(*) AS Total_order
from orders
group by customer_id
HAVING COUNT(*) > 1;

--most popular product
select TOP 1 product_name,
	   COUNT(*) AS Total_order
from orders
group by product_name
order by Total_order desc;

-- Highest selling category(by quantity)
select TOP 1 category,
	   SUM(quantity) as Total_qty
from orders
group by category
order by Total_qty desc;

-- Lowest selling category (by quantity)
select TOP 1 category,
	   SUM(quantity) as total_qty
from orders
group by category
order by total_qty asc;

--second highest price in the Orders table.
select MAX(price) AS highest_price
from orders
where price <(select MAX(price) from orders);

--or--
select price
from(select price,
	 DENSE_RANK()over(order by price desc) as rnk
	 from orders) t
where rnk = 2

-- Customers spending above average
select c.customer_name,SUM(o.price * o.quantity) AS total_revenue
from customers c join orders o
on c.customer_id = o.customer_id
group by customer_name
having SUM(o.price * o.quantity) > 
(select AVG(price * quantity) from orders)

-- category wise rank
select category,
	   SUM(price * quantity) as total_revenue,
	   RANK() over(order by sum(price * quantity) desc) as revenu_rnk
from orders
group by category

--calculate average time between two purchases for each customer
WITH cte AS(SELECT customer_id,order_date,
LAG(order_date) OVER(PARTITION BY customer_id ORDER BY order_date DESC) AS prev_date
FROM orders)

SELECT customer_id,
AVG(DATEDIFF(DAY,prev_date,order_date)) AS avg_gap_date
FROM cte
WHERE prev_date IS NOT NULL
GROUP BY customer_id;

--



