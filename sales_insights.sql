-- Create table
CREATE TABLE Sales (
    order_id INT PRIMARY KEY,
    product VARCHAR(50),
    category VARCHAR(40),
    quantity INT,
    price DECIMAL(10, 2)
);

-- Insert sample data
INSERT INTO Sales (order_id, product, category, quantity, price) VALUES
(101, 'Laptop',   'Electronics', 1, 55000.00),
(102, 'Shoes',    'Fashion',     2, 1500.00),
(103, 'Keyboard', 'Electronics', 3, 750.00),
(104, 'T-Shirt',  'Fashion',     4, 499.00),
(105, 'Book',     'Education',   2, 350.00);

-- Query: Total revenue
-- revenue = SUM(quantity * price)
SELECT 
    SUM(quantity * price) AS total_revenue
FROM Sales;

-- Query: Revenue by category
SELECT 
    category,
    SUM(quantity * price) AS category_revenue
FROM Sales
GROUP BY category;

-- Query: Most sold product by quantity
-- Note: LIMIT is supported in MySQL/Postgres; use TOP 1 in SQL Server
SELECT 
    product,
    SUM(quantity) AS total_qty
FROM Sales
GROUP BY product
ORDER BY total_qty DESC
LIMIT 1;

-- Query: Average order value
SELECT 
    AVG(quantity * price) AS avg_order_value
FROM Sales;
