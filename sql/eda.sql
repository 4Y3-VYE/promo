#Размеры DF
SELECT COUNT(*) AS rows,
COUNT(DISTINCT household_key) AS household,
COUNT(DISTINCT product_id) AS products,
COUNT(DISTINCT store_id) AS stores,
MIN(week_no) AS first_week,
MAX(week_no) AS last_week FROM transactions

#Выручка по неделям
SELECT week_no,
SUM(sales_value) AS revenue,
COUNT(DISTINCT basket_id) AS baskets FROM transactions
GROUP BY week_no
ORDER BY week_no

#Топ категорий на 1 уровне
SELECT p.department,
SUM(t.sales_value) AS revenue
FROM transactions t
JOIN products p ON t.product_id = p.product_id
GROUP BY p.department
ORDER BY revenue DESC
LIMIT 10

#Топ категорий на 2 уровне
SELECT p.commodity_desc,
SUM(t.sales_value) AS revenue
FROM transactions t
JOIN products p ON t.product_id = p.product_id
GROUP BY p.commodity_desc
ORDER BY revenue DESC
LIMIT 10

#Топ категорий на 3 уровне
SELECT p.sub_commodity_desc,
SUM(t.sales_value) AS revenue
FROM transactions t
JOIN products p ON t.product_id = p.product_id
GROUP BY p.sub_commodity_desc
ORDER BY revenue DESC
LIMIT 10

#Важны ли скидки
SELECT 
SUM(CASE WHEN retail_disc < 0 THEN sales_value ELSE 0 END) * 1.0 / SUM(sales_value) AS promo_revenue_share,
SUM(-retail_disc) * 1.0 / SUM(sales_value - retail_disc) AS avg_discount 
FROM transactions

#Доходность товаров со скидками и средняя скидка
SELECT 
p.department,
SUM(CASE WHEN retail_disc < 0 THEN sales_value ELSE 0 END) * 1.0 / SUM(sales_value) AS department_promo_revenue_share,
SUM(-retail_disc) * 1.0 / SUM(sales_value - retail_disc) AS avg_discount 
FROM transactions t
JOIN products p ON t.product_id = p.product_id
GROUP BY p.department

#Ошибки в данных
SELECT
SUM(quantity <= 0) AS bad_qty,
SUM(sales_value <= 0) AS bad_sales,
SUM(retail_disc > 0) AS positive_disc 
FROM transactions