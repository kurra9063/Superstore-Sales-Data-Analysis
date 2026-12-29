-- ============================================================
-- PROJECT: Superstore Sales Data Analysis
-- DATABASE: Superstore_Analysis.db
-- TABLE: superstore
-- TOOL: DB Browser for SQLite
-- DATASET: Sample Superstore (9,994 records)
-- ============================================================

-- 1. Preview the dataset
SELECT *
FROM superstore
LIMIT 10;

-- 2. Dataset overview
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT "Order ID") AS Unique_Orders,
    COUNT(DISTINCT "Customer ID") AS Unique_Customers
FROM superstore;

-- 3. Overall sales and profit
SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Discount), 2) AS Average_Discount
FROM superstore;

-- 4. Sales and profit by category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 5. Sales and profit by region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 6. Sales and profit by sub-category
SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY "Sub-Category"
ORDER BY Total_Profit DESC;

-- 7. Sub-categories with profit above 10,000
SELECT
    "Sub-Category",
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY "Sub-Category"
HAVING SUM(Profit) > 10000
ORDER BY Total_Profit DESC;

-- 8. Top 10 products by sales
SELECT
    "Product Name",
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;

-- 9. Top 10 customers by sales
SELECT
    "Customer Name",
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;

-- 10. Top 10 loss-making products
SELECT
    "Product Name",
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY "Product Name"
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;

-- 11. Sales and profit by customer segment
SELECT
    Segment,
    COUNT(DISTINCT "Order ID") AS Unique_Orders,
    COUNT(*) AS Total_Records,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 12. Discount-level analysis
SELECT
    Discount,
    COUNT(*) AS Total_Records,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;

-- 13. Shipping mode analysis
SELECT
    "Ship Mode",
    COUNT(DISTINCT "Order ID") AS Unique_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY "Ship Mode"
ORDER BY Total_Sales DESC;

-- 14. Yearly sales and profit
SELECT
    Year,
    COUNT(*) AS Total_Records,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Year
ORDER BY Year;

-- 15. Average discount and average profit by sub-category
SELECT
    "Sub-Category",
    ROUND(AVG(Discount), 2) AS Average_Discount,
    ROUND(AVG(Profit), 2) AS Average_Profit
FROM superstore
GROUP BY "Sub-Category"
ORDER BY Average_Discount DESC;

-- 16. Top 10 states by sales
SELECT
    State,
    COUNT(DISTINCT "Order ID") AS Unique_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

-- 17. Customer sales using a Common Table Expression (CTE)
WITH CustomerSales AS (
    SELECT
        "Customer Name",
        SUM(Sales) AS Total_Sales
    FROM superstore
    GROUP BY "Customer Name"
)
SELECT
    "Customer Name",
    ROUND(Total_Sales, 2) AS Total_Sales
FROM CustomerSales
ORDER BY Total_Sales DESC
LIMIT 5;

-- 18. Rank customers by total sales
WITH CustomerSales AS (
    SELECT
        "Customer Name",
        SUM(Sales) AS Total_Sales
    FROM superstore
    GROUP BY "Customer Name"
)
SELECT
    "Customer Name",
    ROUND(Total_Sales, 2) AS Total_Sales,
    RANK() OVER (ORDER BY Total_Sales DESC) AS Sales_Rank
FROM CustomerSales
ORDER BY Sales_Rank
LIMIT 10;

-- 19. Previous order-line sales using LAG()
SELECT
    "Customer Name",
    "Order Date",
    Sales,
    LAG(Sales) OVER (
        PARTITION BY "Customer Name"
        ORDER BY "Order Date"
    ) AS Previous_Order_Line_Sales
FROM superstore
ORDER BY "Customer Name", "Order Date"
LIMIT 20;

-- 20. Next order-line sales using LEAD()
SELECT
    "Customer Name",
    "Order Date",
    Sales,
    LEAD(Sales) OVER (
        PARTITION BY "Customer Name"
        ORDER BY "Order Date"
    ) AS Next_Order_Line_Sales
FROM superstore
ORDER BY "Customer Name", "Order Date"
LIMIT 20;

-- 21. Data quality check for key fields and invalid order dates
SELECT
    SUM(CASE
        WHEN "Order ID" IS NULL OR TRIM("Order ID") = ''
        THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE
        WHEN "Customer Name" IS NULL OR TRIM("Customer Name") = ''
        THEN 1 ELSE 0 END) AS Missing_Customer,
    SUM(CASE
        WHEN "Product Name" IS NULL OR TRIM("Product Name") = ''
        THEN 1 ELSE 0 END) AS Missing_Product,
    SUM(CASE
        WHEN "Order Date" IS NULL
          OR TRIM("Order Date") = ''
          OR "Order Date" LIKE '1900%'
        THEN 1 ELSE 0 END) AS Invalid_Order_Date
FROM superstore;

-- 22. Inspect the invalid order-date record
SELECT
    "Row ID",
    "Order ID",
    "Customer Name",
    "Order Date",
    Sales,
    Profit
FROM superstore
WHERE "Order Date" IS NULL
   OR TRIM("Order Date") = ''
   OR "Order Date" LIKE '1900%';

-- 23. Date range and number of distinct order dates
-- Note: the source contains one invalid date (1900-01-00).
-- Exclude it from the date-range calculation.
SELECT
    MIN("Order Date") AS First_Valid_Order_Date,
    MAX("Order Date") AS Last_Valid_Order_Date,
    COUNT(DISTINCT "Order Date") AS Unique_Valid_Order_Dates
FROM superstore
WHERE "Order Date" IS NOT NULL
  AND TRIM("Order Date") <> ''
  AND "Order Date" NOT LIKE '1900%';

-- ============================================================
-- END OF PROJECT QUERIES
-- ============================================================
