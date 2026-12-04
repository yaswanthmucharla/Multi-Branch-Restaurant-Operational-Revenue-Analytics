#Category 3: Customer Behavior & Segmentation
-- 1. Total unique active customers across branches
SELECT 
    COUNT(DISTINCT Customer_ID) AS total_unique_customers
FROM customers;

-- 2. Top 10 highest-spending customers (Customer Lifetime Value insight)
SELECT 
    c.Customer_ID,
    c.Customer_Name,
    ROUND(SUM(o.Final_Paid_Amount), 2) AS total_spent
FROM orders_header o
JOIN customers c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY total_spent DESC
LIMIT 10;

-- 3. Distribution of repeat customers vs. one-time customers
WITH customer_orders AS (
    SELECT Customer_ID, COUNT(Order_ID) AS order_count
    FROM orders_header
    GROUP BY Customer_ID
)
SELECT 
    CASE 
        WHEN order_count = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(Customer_ID) AS customer_count
FROM customer_orders
GROUP BY customer_type;

-- 4. Average frequency of orders per customer
SELECT 
    ROUND(COUNT(Order_ID) / COUNT(DISTINCT Customer_ID), 2) AS avg_orders_per_customer
FROM orders_header;