-- =========================================
-- Project: QuickCart Grocery Analysis
-- =========================================
SELECT * FROM quickcart_project.products;
USE quickcart_project;

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    original_price FLOAT,
    discount FLOAT,
    final_price FLOAT,
    rating FLOAT,
    stock INT
);
CREATE TABLE customers (
customer_id INT,
customer_name Varchar (50),
city Varchar (50)
);
CREATE TABLE orders (
order_id INT,
customer_id INT,
product_id INT,
quantity INT,
order_date DATE
);
-- (DATA CLEANING)
-- checking null values 
select* from products
where product_id is null
or
product_name is null 
or category is null 
or discount is null 
or final_price is null 
or rating is null 
or stock is null ;


SELECT 
COUNT(*) as total_rows,
COUNT(original_price) as non_null_price
FROM products;
SELECT * FROM products;

SELECT * FROM customers
WHERE customer_id IS NULL 
OR customer_name IS NULL 
OR city IS NULL;
   
select* from orders 
where customer_id is null 
or product_id is null 
or quantity is null 
or order_date is null;   -- ( there is no null value in  all three tables)
   
   -- chacking duplicate 
SELECT product_name, COUNT(*) FROM products
GROUP BY product_name
HAVING COUNT(*) > 1; 

-- checking wrong value    
SELECT * FROM products
WHERE final_price > original_price;

-- check negetive value 
SELECT * FROM products
WHERE original_price < 0 OR stock < 0;

-- check missing products
SELECT DISTINCT o.product_id
FROM orders o
LEFT JOIN products p 
ON o.product_id = p.product_id
WHERE p.product_id IS NULL;

SELECT 
    o.order_id,
    c.customer_name,
    p.product_name,
    p.final_price,
    o.quantity
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id;

-- Business Analysis Queries

-- What is total revenue ?
SELECT 
SUM(o.quantity * p.final_price) AS total_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id; 

-- product with low stock
SELECT * FROM products
WHERE stock < 20;

-- Highly Rated Products
SELECT product_name, rating FROM products
WHERE rating > 4; 

-- total number of ordders 
SELECT COUNT(*) AS total_orders FROM orders;

-- highest discount product 
SELECT product_name, discount FROM products
ORDER BY discount DESC;

-- Category-wise Revenue
SELECT p.category, SUM(o.quantity * p.final_price) AS revenue FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category;

-- total product in each category
SELECT category, COUNT(*) AS total_products FROM products
GROUP BY category;

-- Average Product Price
SELECT AVG(final_price) AS average_price
FROM products;

-- total qnty sold 
SELECT SUM(quantity) AS total_quantity_sold FROM orders;

-- products with no stock
SELECT * FROM products
WHERE stock = 0;

-- Highest Rated Product
SELECT * FROM products
ORDER BY rating DESC
LIMIT 1;

-- Lowest Rated Product
SELECT * FROM products
ORDER BY rating ASC
LIMIT 1;

-- total orders 
SELECT COUNT(order_id) AS total_orders FROM orders;

-- top customers 
SELECT c.customer_name, SUM(o.quantity * p.final_price) AS total_spending FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spending DESC;
 
 -- monthly revenue trends 
 SELECT MONTH(order_date) AS month, SUM(o.quantity * p.final_price) AS revenue FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY month
ORDER BY month;
 -- highest discount product 
 SELECT product_name, discount FROM products
ORDER BY discount DESC
LIMIT 5;

-- most order product 
SELECT p.product_name,SUM(o.quantity) AS total_quantity FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC;




