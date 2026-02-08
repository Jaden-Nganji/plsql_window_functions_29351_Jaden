-- Car Sales Performance & Customer Purchase Analysis
-- SQL Analysis: JOIN Operations

-- 1. INNER JOIN: Retrieve valid car sales with matching customers and vehicles
-- Ensures we only see complete transaction records.
SELECT 
    s.sale_id,
    c.full_name AS customer_name,
    car.brand,
    car.model,
    s.sale_date,
    s.total_amount
FROM car_sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN cars car ON s.car_id = car.car_id;

-- 2. LEFT JOIN: Identify customers who have never purchased a vehicle
-- Useful for targeted re-engagement marketing campaigns.
SELECT 
    c.full_name,
    c.region,
    c.registration_date
FROM customers c
LEFT JOIN car_sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;

-- 3. RIGHT JOIN: Detect car models with zero sales
-- Informs inventory decisions (e.g., potential clearance or model discontinuation).
SELECT 
    car.brand,
    car.model,
    car.car_type,
    car.price
FROM car_sales s
RIGHT JOIN cars car ON s.car_id = car.car_id
WHERE s.sale_id IS NULL;

-- 4. FULL OUTER JOIN (MySQL using UNION): Compare matched and unmatched customers and cars
-- Provides a full census of entities within the sales ecosystem.
SELECT c.full_name AS customer, car.model AS car
FROM customers c
LEFT JOIN car_sales s ON c.customer_id = s.customer_id
LEFT JOIN cars car ON s.car_id = car.car_id
UNION
SELECT c.full_name AS customer, car.model AS car
FROM cars car
LEFT JOIN car_sales s ON car.car_id = s.car_id
LEFT JOIN customers c ON s.customer_id = c.customer_id;

-- 5. SELF JOIN: Compare customers who purchased cars within the same region
-- Helpful for geographic market share analysis.
SELECT 
    c1.region,
    c1.full_name AS customer_a,
    c2.full_name AS customer_b
FROM customers c1
JOIN customers c2 ON c1.region = c2.region AND c1.customer_id < c2.customer_id
ORDER BY c1.region;
