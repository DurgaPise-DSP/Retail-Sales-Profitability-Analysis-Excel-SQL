# Retail Sales & Profitability Analysis (Excel & SQL)

## Project Overview
An exploratory data analysis of 9,994 retail order records from the Superstore dataset to identify top-performing regions, evaluate discount impacts, and isolate loss-making product lines.

## Tools & Techniques
* **Microsoft Excel:** Data cleaning (`Remove Duplicates`, `IFERROR`, nested `IF`), engineered columns (`Profit Margin %`, `Discount Tier`), Pivot Tables, `XLOOKUP`, and comparative dashboard charts.
* **SQL (SQLite / DBeaver):** Data ingestion, aggregations (`SUM`, `COUNT`, `AVG`, `ROUND`), `GROUP BY`, `HAVING`, filtering, and multi-column sorting.

## Key Business Insights
* **Overall Performance:** Generated **$2,296,195.59 in total sales** and **$286,241.42 in net profit** (12.47% overall profit margin).
* **Discount Impact:** High-discount orders (>20% off) generated $362,485.21 in sales but produced a **-$135,357.76 net loss** (-78.4% average margin). Low-discount and full-price orders drove all positive net profit.
* **Loss-Making Sub-Categories:** **Tables (-$17,725.48)**, **Bookcases (-$3,472.56)**, and **Supplies (-$1,189.10)** operated at a net loss due to heavy discounting.
* **Regional & Category Leaders:** **West** led total profitability ($108,329.81 profit) and **California** led state revenue ($457,576.27), while **Technology** delivered the highest profit margins across regions.

## Repository Contents
* `Superstore_Excel_Analysis.xlsx` — Complete Excel workbook containing raw data, cleaned dataset, Pivot Tables, `XLOOKUP` lookup card, and visual summary.
* `Superstore_Sales_Cleaned.csv` — Cleaned dataset imported into DBeaver for SQL querying.
* `sales_analysis_queries.sql` — SQL queries evaluating KPIs, regional splits, discount tiers, top states, and unprofitable sub-categories.

## Dashboard & Query Previews

### Excel Summary Dashboard
![Excel Dashboard](Superstore_Sales_Excel_Dashboard.png)

### SQL Query Previews (DBeaver)

**1. Overall Business KPIs**
![Query 1 Output](superstore_sales_sql_query1.png)

**2. Sales and Profit by Region and Category**
![Query 2 Output](superstore_sales_sql_query2.png)

**3. Loss-Making Sub-Categories**
![Query 3 Output](superstore_sales_sql_query3.png)

**4. Performance by Discount Tier**
![Query 4 Output](superstore_sales_sql_query4.png)

**5. Top 5 States by Revenue**
![Query 5 Output](superstore_sales_sql_query5.png)
