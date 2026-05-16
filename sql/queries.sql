SELECT SUM(revenue) AS total_revenue
FROM sales;
SELECT SUM(profit) AS total_profit
FROM sales;
SELECT 
    p.product_name,
    SUM(s.revenue) AS total_revenue
FROM sales s
JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 5;
SELECT 
    v.vendor_name,
    SUM(s.profit) AS total_profit
FROM sales s
JOIN products p
ON s.product_id = p.product_id
JOIN vendors v
ON p.vendor_id = v.vendor_id
GROUP BY v.vendor_name
ORDER BY total_profit DESC;

SELECT 
    MONTH(order_date) AS month,
    SUM(revenue) AS total_sales
FROM sales
GROUP BY MONTH(order_date)
ORDER BY month;
SELECT 
    p.category,
    SUM(s.profit) AS total_profit
FROM sales s
JOIN products p
ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_profit DESC;

SELECT 
    p.product_name,
    SUM(s.profit) AS total_profit
FROM sales s
JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_profit ASC
LIMIT 10;
SELECT 
    p.product_name,
    i.stock_quantity
FROM inventory i
JOIN products p
ON i.product_id = p.product_id
ORDER BY i.stock_quantity DESC
LIMIT 10;

SELECT 
    v.vendor_name,
    COUNT(p.product_id) AS total_products
FROM vendors v
JOIN products p
ON v.vendor_id = p.vendor_id
GROUP BY v.vendor_name
ORDER BY total_products DESC;
