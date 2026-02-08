# Project Title: Car Sales Performance & Customer Purchase Analysis
 
---

## 1. Business Problem
A car dealership company operates multiple branches across different regions and sells various types of vehicles, including sedans, SUVs, trucks, and electric cars. The Sales and Management department wants to analyze vehicle sales performance, customer buying behavior, and monthly revenue trends to improve pricing strategies, inventory planning, and targeted promotions.

**Data Challenge:**
Car sales data is distributed across multiple relational tables such as customers, vehicles, and sales transactions. Identification of top-selling car models, high-value customers, and sales growth requires SQL JOINs and Window Functions.

**Expected Outcome:**
- Identify best-selling car models per region.
- Track monthly and cumulative car sales revenue.
- Detect customers who have never purchased a vehicle.
- Segment customers based on total spending.

---

## 2. Schema and ER Diagram
The database `car_sales_db` consists of three main tables: `customers`, `cars`, and `car_sales`.

### ER Diagram
```mermaid
erDiagram
    customers ||--o{ car_sales : "places"
    cars ||--o{ car_sales : "sold in"
    
    customers {
        int customer_id PK
        string full_name
        string region
        date registration_date
    }
    
    cars {
        int car_id PK
        string brand
        string model
        string car_type
        decimal price
    }
    
    car_sales {
        int sale_id PK
        int customer_id FK
        int car_id FK
        date sale_date
        int quantity
        decimal total_amount
    }
```

---

## 3. JOIN Queries
The following JOIN operations are used to derive meaningful relationships from the data:

### Inner Join: Complete Transactions
Retrieves valid sales with matching customer and car details.
```sql
SELECT s.sale_id, c.full_name AS customer_name, car.brand, car.model, s.sale_date, s.total_amount
FROM car_sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN cars car ON s.car_id = car.car_id;
```

### Left Join: Unengaged Customers
Identifies customers who have registered but never made a purchase.
```sql
SELECT c.full_name, c.region, c.registration_date
FROM customers c
LEFT JOIN car_sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;
```

### Right Join: Unsold Inventory
Detects car models that have zero sales, informing inventory clearance decisions.
```sql
SELECT car.brand, car.model, car.car_type, car.price
FROM car_sales s
RIGHT JOIN cars car ON s.car_id = car.car_id
WHERE s.sale_id IS NULL;
```

---

## 4. Window Function Queries
Advanced analysis using Window Functions to track performance and trends:

### Regional Ranking
Ranks the top-selling car models per region using `RANK()`.
```sql
SELECT region, brand, model, total_sales_revenue,
RANK() OVER (PARTITION BY region ORDER BY total_sales_revenue DESC) AS regional_rank
FROM (
    SELECT cust.region, c.brand, c.model, SUM(s.total_amount) AS total_sales_revenue
    FROM car_sales s
    JOIN cars c ON s.car_id = c.car_id
    JOIN customers cust ON s.customer_id = cust.customer_id
    GROUP BY cust.region, c.brand, c.model
) sales_summary;
```

### Revenue Growth (MoM)
Analyzes month-over-month revenue growth using `LAG()`.
```sql
SELECT sale_month, current_month_revenue,
LAG(current_month_revenue) OVER (ORDER BY sale_month) AS previous_month_revenue,
(current_month_revenue - LAG(current_month_revenue) OVER (ORDER BY sale_month)) AS revenue_growth
FROM (
    SELECT DATE_FORMAT(sale_date, '%Y-%m') AS sale_month, SUM(total_amount) AS current_month_revenue
    FROM car_sales
    GROUP BY sale_month
) AS MonthlyPerformance;
```

---

## 5. Key Insights
- **Descriptive:** Identify top-selling car models and peak sales months.
- **Diagnostic:** Explain why certain car types (e.g., SUVs) generate higher revenue in specific regions.
- **Prescriptive:** Recommend inventory focus on high-demand vehicles and VIP customer incentives based on spending quartiles.

---

## 6. References
- **Database Engine:** MySQL
- **Tooling:** VS Code, MySQL Workbench
- **Visualization:** Mermaid.js for ER Diagrams
- **Documentation:** Markdown

---

## 7. Integrity Statement
I hereby declare that this SQL project is my original work. All queries and database designs were developed to address the specific business challenges outlined in the business context.

---
