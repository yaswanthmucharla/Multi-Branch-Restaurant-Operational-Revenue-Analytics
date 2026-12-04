#Category 2: Menu & Product Performance Analysis

-- 1. Top 5 best-selling menu items by total quantity sold
SELECT 
    m.Item_Name,
    m.Main_Category,
    SUM(od.Quantity) AS total_quantity_sold
FROM order_details od
JOIN menu_master m ON od.Item_ID = m.Item_ID
GROUP BY m.Item_Name, m.Main_Category
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- 2. Top 5 menu items generating the highest total revenue
SELECT 
    m.Item_Name,
    m.Main_Category,
    ROUND(SUM(od.Line_Total_Amount), 2) AS total_item_revenue
FROM order_details od
JOIN menu_master m ON od.Item_ID = m.Item_ID
GROUP BY m.Item_Name, m.Main_Category
ORDER BY total_item_revenue DESC
LIMIT 5;

-- 3. Category-wise sales distribution
SELECT 
    m.Main_Category,
    SUM(od.Quantity) AS total_quantity_sold,
    ROUND(SUM(od.Line_Total_Amount), 2) AS category_revenue
FROM order_details od
JOIN menu_master m ON od.Item_ID = m.Item_ID
GROUP BY m.Main_Category
ORDER BY category_revenue DESC;

-- 4. Least performing or lowest revenue-generating menu items
SELECT 
    m.Item_Name,
    m.Main_Category,
    ROUND(SUM(od.Line_Total_Amount), 2) AS total_item_revenue
FROM order_details od
JOIN menu_master m ON od.Item_ID = m.Item_ID
GROUP BY m.Item_Name, m.Main_Category
ORDER BY total_item_revenue ASC
LIMIT 5;