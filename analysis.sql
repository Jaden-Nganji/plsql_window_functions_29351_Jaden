-- Car Sales Performance & Customer Purchase Analysis
-- SQL Analysis: Window Functions

-- 1. Rank top-selling car models per region using RANK()
-- This helps identify regional consumer preferences.
SELECT 
    region,
    brand,
    model,
    total_sales_revenue,
    RANK() OVER (PARTITION BY region ORDER BY total_sales_revenue DESC) AS regional_rank
FROM (
    SELECT 
        cust.region,
        c.brand,
        c.model,
        SUM(s.total_amount) AS total_sales_revenue
    FROM car_sales s
    JOIN cars c ON s.car_id = c.car_id
    JOIN customers cust ON s.customer_id = cust.customer_id
    GROUP BY cust.region, c.brand, c.model
) sales_summary;

-- 2. Calculate running monthly sales revenue using SUM() OVER()
-- Provides a cumulative view of income over time.
SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS sale_month,
    SUM(total_amount) AS monthly_revenue,
    SUM(SUM(total_amount)) OVER (ORDER BY DATE_FORMAT(sale_date, '%Y-%m')) AS cumulative_revenue
FROM car_sales
GROUP BY sale_month;

-- 3. Analyze month-over-month revenue growth using LAG()
-- Essential for tracking sales velocity and performance trends.
SELECT 
    sale_month,
    current_month_revenue,
    LAG(current_month_revenue) OVER (ORDER BY sale_month) AS previous_month_revenue,
    (current_month_revenue - LAG(current_month_revenue) OVER (ORDER BY sale_month)) AS revenue_growth
FROM (
    SELECT 
        DATE_FORMAT(sale_date, '%Y-%m') AS sale_month,
        SUM(total_amount) AS current_month_revenue
    FROM car_sales
    GROUP BY sale_month
) AS MonthlyPerformance;

-- 4. Segment customers into spending quartiles using NTILE(4)
-- Allows marketing to identify high-value (VIP) customers.
SELECT 
    cust.full_name,
    SUM(s.total_amount) AS total_spending,
    NTILE(4) OVER (ORDER BY SUM(s.total_amount) DESC) AS customer_tier
FROM customers cust
JOIN car_sales s ON cust.customer_id = s.customer_id
GROUP BY cust.customer_id, cust.full_name;

-- 5. Compute a 3-month moving average of car sales revenue using AVG() OVER()
-- Smooths out short-term fluctuations to see broader trends.
SELECT 
    sale_month,
    monthly_revenue,
    AVG(monthly_revenue) OVER (ORDER BY sale_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS three_month_moving_avg
FROM (
    SELECT 
        DATE_FORMAT(sale_date, '%Y-%m') AS sale_month,
        SUM(total_amount) AS monthly_revenue
    FROM car_sales
    GROUP BY sale_month
) AS MonthlyPerformance;
