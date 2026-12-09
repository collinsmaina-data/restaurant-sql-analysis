USE restaurant_db;

-- ==========================================
-- OBJECTIVE 1: EXPLORE THE ITEMS TABLE
-- ==========================================

-- 1.1 View menu_items table and find total number of items on the menu
SELECT * FROM menu_items;
SELECT COUNT(*) AS total_menu_items FROM menu_items;

-- 1.2 Least and most expensive items on the menu
SELECT * FROM menu_items ORDER BY price ASC LIMIT 1;
SELECT * FROM menu_items ORDER BY price DESC LIMIT 1;

-- 1.3 Number of Italian dishes, plus least and most expensive Italian dishes
SELECT COUNT(*) AS total_italian_dishes FROM menu_items WHERE category = 'Italian';
SELECT * FROM menu_items WHERE category = 'Italian' ORDER BY price ASC LIMIT 1;
SELECT * FROM menu_items WHERE category = 'Italian' ORDER BY price DESC LIMIT 1;

-- 1.4 Number of dishes and average dish price within each category
SELECT 
    category, 
    COUNT(menu_item_id) AS num_dishes, 
    ROUND(AVG(price), 2) AS avg_price
FROM menu_items
GROUP BY category;


-- ==========================================
-- OBJECTIVE 2: EXPLORE THE ORDERS TABLE
-- ==========================================

-- 2.1 View order_details table and find the date range
SELECT * FROM order_details LIMIT 10;
SELECT MIN(order_date) AS start_date, MAX(order_date) AS end_date FROM order_details;

-- 2.2 Total orders and total items ordered within this date range
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_items_ordered
FROM order_details;

-- 2.3 Orders with the most number of items
SELECT 
    order_id, 
    COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
ORDER BY num_items DESC;

-- 2.4 Number of orders with more than 12 items
SELECT COUNT(*) AS orders_over_12_items
FROM (
    SELECT order_id, COUNT(item_id) AS num_items
    FROM order_details
    GROUP BY order_id
    HAVING num_items > 12
) AS large_orders;


-- ==========================================
-- OBJECTIVE 3: ANALYZE CUSTOMER BEHAVIOR
-- ==========================================

-- 3.1 Combine menu_items and order_details into a single table
SELECT *
FROM order_details od
LEFT JOIN menu_items mi
    ON od.item_id = mi.menu_item_id
LIMIT 20;

-- 3.2 Least and most ordered items and their categories
SELECT 
    mi.item_name, 
    mi.category, 
    COUNT(od.order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi
    ON od.item_id = mi.menu_item_id
GROUP BY mi.item_name, mi.category
ORDER BY num_purchases ASC;

-- 3.3 Top 5 orders that spent the most money (also answers the Final Project Question)
SELECT 
    od.order_id, 
    SUM(mi.price) AS total_spend
FROM order_details od
LEFT JOIN menu_items mi
    ON od.item_id = mi.menu_item_id
GROUP BY od.order_id
ORDER BY total_spend DESC
LIMIT 5;

-- 3.4 Details of the highest spend order (Order #440)
SELECT 
    mi.category, 
    mi.item_name, 
    COUNT(od.item_id) AS qty, 
    SUM(mi.price) AS total_spend
FROM order_details od
LEFT JOIN menu_items mi
    ON od.item_id = mi.menu_item_id
WHERE od.order_id = 440
GROUP BY mi.category, mi.item_name
ORDER BY mi.category;

-- 3.5 BONUS: Details of the top 5 highest spend orders
SELECT 
    od.order_id, 
    mi.category, 
    COUNT(od.item_id) AS num_items, 
    SUM(mi.price) AS category_spend
FROM order_details od
LEFT JOIN menu_items mi
    ON od.item_id = mi.menu_item_id
WHERE od.order_id IN (440, 2075, 1957, 330, 2675)
GROUP BY od.order_id, mi.category
ORDER BY od.order_id, category_spend DESC;
