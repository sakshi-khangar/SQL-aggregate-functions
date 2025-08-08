CREATE DATABASE sales_data;
use sales_data;
CREATE TABLE sales_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity_sold INT,
    unit_price DECIMAL(10,2),
    sale_date DATE
);
INSERT INTO sales_data (product_name, category, quantity_sold, unit_price, sale_date) VALUES
('Laptop', 'Electronics', 5, 50000.00, '2025-08-01'),
('Smartphone', 'Electronics', 10, 20000.00, '2025-08-02'),
('Headphones', 'Accessories', 15, 1500.00, '2025-08-02'),
('Mouse', 'Accessories', 20, 800.00, '2025-08-03'),
('Notebook', 'Stationery', 50, 40.00, '2025-08-01'),
('Pen', 'Stationery', 100, 10.00, '2025-08-03'),
('Tablet', 'Electronics', 3, 30000.00, '2025-08-04');

select * from sales_data;

#total quantity sold by category
SELECT category, SUM(quantity_sold) AS total_quantity  FROM sales_data GROUP BY category;

#AVERAGE price by category
SELECT category, AVG(unit_price) AS avg_price FROM sales_data GROUP BY category;

#Count of product in each category
SELECT category, COUNT(*) AS product_count FROM sales_data group by category;

#categories with more than 1 product sold
SELECT category, COUNT(*) AS product_count FROM sales_data group by category HAVING COUNT(*) >1;

#Total revenue by category
SELECT category, SUM(quantity_sold * unit_price) AS total_revenue FROM sales_data group by category;

#Hightest unit price per category
SELECT category, MAX(unit_price) AS highest_price FROM sales_data GROUP BY category;

#Rounded average unit price
SELECT category, ROUND (AVG(unit_price),2) AS rounded_avg_price FROM sales_data group by category;


