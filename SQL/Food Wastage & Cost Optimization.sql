#Category 5: Food Wastage & Cost Optimization

-- 1. Total food wastage cost and quantity by branch
SELECT 
    b.Branch_Name,
    ROUND(SUM(fw.Loss_Amount), 2) AS total_wastage_cost,
    SUM(fw.Wasted_Quantity) AS total_wastage_qty
FROM food_wastage fw
JOIN branches_master b ON fw.Branch_ID = b.Branch_ID
GROUP BY b.Branch_Name
ORDER BY total_wastage_cost DESC;

-- 2. Top food items contributing the highest wastage loss
SELECT 
    m.Item_Name,
    m.Main_Category,
    ROUND(SUM(fw.Loss_Amount), 2) AS total_wastage_cost,
    SUM(fw.Wasted_Quantity) AS total_wasted_qty
FROM food_wastage fw
JOIN menu_master m ON fw.Item_ID = m.Item_ID
GROUP BY m.Item_Name, m.Main_Category
ORDER BY total_wastage_cost DESC
LIMIT 5;

-- 3. Wastage reasons breakdown across all branches
SELECT 
    Wastage_Reason,
    COUNT(Wastage_ID) AS total_incidents,
    ROUND(SUM(Loss_Amount), 2) AS total_loss_amount
FROM food_wastage
GROUP BY Wastage_Reason
ORDER BY total_loss_amount DESC;

-- 4. Branch-wise wastage percentage compared to total revenue
SELECT 
    b.Branch_Name,
    COALESCE(w.total_wastage_cost, 0) AS total_wastage_cost,
    COALESCE(r.total_revenue, 0) AS total_revenue,
    ROUND((COALESCE(w.total_wastage_cost, 0) / COALESCE(r.total_revenue, 1)) * 100, 2) AS wastage_percentage_of_revenue
FROM branches_master b
LEFT JOIN (
    SELECT 
        Branch_ID, 
        ROUND(SUM(Loss_Amount), 2) AS total_wastage_cost
    FROM food_wastage 
    GROUP BY Branch_ID
) w ON b.Branch_ID = w.Branch_ID
LEFT JOIN (
    SELECT 
        Branch_ID, 
        ROUND(SUM(Final_Paid_Amount), 2) AS total_revenue
    FROM orders_header 
    GROUP BY Branch_ID
) r ON b.Branch_ID = r.Branch_ID;