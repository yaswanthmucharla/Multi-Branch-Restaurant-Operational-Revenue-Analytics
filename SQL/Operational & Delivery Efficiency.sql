#Category 4: Operational & Delivery Efficiency

-- 1. Order status breakdown (Completed, Cancelled, Delivered, Pending)
SELECT 
    Order_Status,
    COUNT(Order_ID) AS total_orders
FROM orders_header
GROUP BY Order_Status
ORDER BY total_orders DESC;

-- 2. Order channel distribution (Dine-in vs. Takeaway vs. Online/Delivery)
SELECT 
    Order_Channel,
    COUNT(Order_ID) AS total_orders,
    ROUND(COUNT(Order_ID) * 100.0 / (SELECT COUNT(*) FROM orders_header), 2) AS percentage_share
FROM orders_header
GROUP BY Order_Channel
ORDER BY total_orders DESC;

-- 3. Peak days of the week ordering volume
SELECT 
    c.Day_Name,
    COUNT(o.Order_ID) AS total_orders
FROM orders_header o
JOIN calendar_master c ON o.Order_Date = c.Date
GROUP BY c.Day_Name
ORDER BY total_orders DESC;

-- 4. Payment Mode breakdown across orders
SELECT 
    Payment_Mode,
    COUNT(Order_ID) AS total_orders,
    ROUND(SUM(Final_Paid_Amount), 2) AS total_amount
FROM orders_header
GROUP BY Payment_Mode
ORDER BY total_orders DESC;