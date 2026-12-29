# Superstore Sales Data Analysis — Excel \& SQL

## Project Overview

This project analyzes the Sample Superstore retail dataset to explore sales, profit, customers, products, regions, discounts, shipping methods, and yearly performance.

The goal is to turn raw sales records into useful business insights using spreadsheet analysis and SQL queries.

## Dataset

* **Dataset:** Sample Superstore
* **Records:** 9,994
* **Unique orders:** 5,009
* **Unique customers:** 793
* **Period covered by valid order dates:** 2014-01-03 to 2017-12-30
* **Data note:** One record contains an invalid order date (`1900-01-00`). It was identified during data-quality checks and excluded from the valid date-range calculation. The original record was not altered.

## Tools Used

* Microsoft Excel — spreadsheet summaries and analysis
* SQLite — database querying
* DB Browser for SQLite — importing the CSV and running SQL
* SQL — aggregation, filtering, ranking, and window functions

## Files

|File|Description|
|-|-|
|`Superstore\_Sales\_Analysis\_Final.sql`|Final SQL analysis queries|
|`Superstore\_Analysis.db`|SQLite database containing the imported `superstore` table|
|`Superstore\_Data.csv`|CSV data imported into SQLite|
|`README.md`|Project documentation|

If you choose not to publish the database or CSV, the SQL script can be run after importing the Sample Superstore CSV into a SQLite database and naming the table `superstore`.

## Analysis Performed

1. Dataset overview and overall sales/profit totals
2. Sales and profit by category, region, and sub-category
3. Sub-categories exceeding a profit threshold
4. Top 10 products by sales
5. Top 10 customers by sales
6. Loss-making products
7. Customer segment performance
8. Discount-level performance
9. Shipping mode performance
10. Yearly sales and profit trends
11. Average discount and average profit by sub-category
12. Top 10 states by sales
13. Customer sales using a Common Table Expression (CTE)
14. Customer sales ranking using `RANK()`
15. Previous and next order-line sales using `LAG()` and `LEAD()`
16. Data-quality checks for missing identifiers and invalid order dates

## SQL Concepts Demonstrated

* `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
* Aggregate functions: `SUM()`, `AVG()`, `COUNT()`, `MIN()`, `MAX()`
* `GROUP BY` and `HAVING`
* `CASE` expressions
* Common Table Expressions (CTEs)
* Window functions: `RANK()`, `LAG()`, `LEAD()`
* `COUNT(DISTINCT ...)`
* Data-quality checks using conditional aggregation

## Key Business Insights

* Total sales were approximately **2,297,200.86** and total profit was approximately **286,397.02**.
* Technology generated the highest sales among the three categories.
* The West region had the highest regional sales.
* Consumer was the largest customer segment by sales and profit.
* California recorded the highest sales among the states in the analysis.
* Tables, Bookcases, and Supplies had negative total profit at the sub-category level.
* Texas had high sales but a negative total profit.
* Standard Class had the highest total sales and profit among shipping modes.
* 2017 recorded the highest yearly sales and profit in the dataset.
* One invalid order date was detected during data-quality validation.

## How to Run

1. Install DB Browser for SQLite.
2. Create or open a SQLite database.
3. Import the Sample Superstore CSV using **File → Import → Table from CSV file**.
4. Name the imported table `superstore`.
5. Ensure the option **Column names in first line** is selected during import.
6. Open `Superstore\_Sales\_Analysis\_Final.sql` in the **Execute SQL** tab.
7. Run the queries. You can execute individual sections or the full script.

## Notes and Limitations

* Column names containing spaces are quoted in the SQL script, for example `"Order Date"` and `"Product Name"`.
* The analysis uses the dataset as imported; the invalid date is documented rather than silently corrected.
* `COUNT(\*)` represents dataset rows (order lines), while `COUNT(DISTINCT "Order ID")` represents unique orders.
* The project demonstrates descriptive analysis of the supplied sample dataset; findings should not be treated as predictions or claims about all retail businesses.

## Author

**Kurra Ravi Kumar**

B.Tech — Computer Science and Engineering (Cyber Security)

\---

*This project was created for learning, SQL practice, and data analytics portfolio demonstration.*

