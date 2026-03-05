-- 2. Revenue & Profit Analysis
#Revenue & Profit Analysis is an analysis that measures the company's sales volume, profitability, which products/categories/brands are more profitable, and the financial impact of refunds.

-- 2.1) Total Revenue
#Business Problem: How much did the company sell in total?
#Data to be used: orders_staging, products_staging

SELECT * FROM orders_staging;

SELECT 
    ROUND(SUM(total_amount),2) AS total_revenue
FROM orders_staging
WHERE order_status NOT IN ('cancelled');

-- 2.2) Total Profit
#Business Problem: What is the real income?

SELECT 
    ROUND(SUM((o.unit_price - p.cost) * o.quantity),2) AS total_profit
FROM orders_staging as o
JOIN products_staging as p 
ON o.product_id = p.product_id
WHERE o.order_status NOT IN ('cancelled');

-- 2.3) Profitability by Category
#Business Problem: Which category makes money?

SELECT 
    p.category,
    ROUND(SUM(o.total_amount),2) AS revenue,
    ROUND(SUM((o.unit_price - p.cost) * o.quantity),2) AS profit,
    ROUND(
        SUM((o.unit_price - p.cost) * o.quantity) 
        / SUM(o.total_amount) * 100,2
    ) AS profit_margin_percentage
FROM orders_staging o
JOIN products_staging p 
ON o.product_id = p.product_id
WHERE o.order_status NOT IN ('cancelled')
GROUP BY p.category
ORDER BY profit_margin_percentage DESC;

-- 2.4) Brand-Based Profitability
#Business Problem: Which brand really makes money?

SELECT 
    p.brand,
    ROUND(SUM(o.total_amount),2) AS revenue,
    ROUND(SUM((o.unit_price - p.cost) * o.quantity),2) AS profit,
    ROUND(
        SUM((o.unit_price - p.cost) * o.quantity)
        / SUM(o.total_amount) * 100,2
    ) AS profit_margin_percentage
FROM orders_staging o
JOIN products_staging p 
ON o.product_id = p.product_id
WHERE o.order_status NOT IN ('cancelled')
GROUP BY p.brand
ORDER BY profit_margin_percentage DESC;

-- 2.5) Refund Impact
#Business Problem: How much damage do refunds cause?

#Refund Revenue Loss:
SELECT 
    ROUND(SUM(total_amount),2) AS refunded_revenue
FROM orders_staging
WHERE refund_flag = 1;

#Refunded Ratio:
SELECT 
    ROUND(
        SUM(CASE WHEN refund_flag = 1 THEN 1 ELSE 0 END)
        / COUNT(*) * 100,2
    ) AS refund_rate_percentage
FROM orders_staging;

#Effect of Refund on Profit:
SELECT 
    ROUND(SUM((o.unit_price - p.cost) * o.quantity),2) AS refunded_profit_loss
FROM orders_staging o
JOIN products_staging p 
ON o.product_id = p.product_id
WHERE o.refund_flag = 1;









