# Retail sales and profitability analysis

I use SQL to turn transaction-level data into operational KPIs and identify revenue and profit patterns across regions and categories. This portfolio case study uses 1,200 synthetic orders, not confidential client data.

![Data-derived interactive dashboard design](analysis_preview.png)

**[Explore the interactive dashboard](dashboard.html)** — download the HTML file and open it in a browser. Use the filter and Reset button to explore the calculated views offline.

## Results

| Metric | Value |
|---|---:|
| Orders | 1,200 |
| Net revenue (INR) | 12,024,468.03 |
| Gross profit (INR) | 3,463,261.42 |
| Gross margin | 28.80% |

The leading region by net sales is **South** (3,200,379.58 INR). I compare margin as well as revenue before assessing regional performance.

## Files and execution

- [Sales dataset](sales.csv): order ID, date, region, category, quantity, unit price, unit cost, discount.
- [Schema](01_schema.sql): normalized region/category dimensions, fact table, keys and indexes.
- [Load script](02_load.sql): inserts the included dataset.
- [Analysis queries](03_analysis.sql): JOINs, views, aggregates, CTEs, LAG and DENSE_RANK.
- [Query outputs](outputs/): computed KPI, monthly, regional, category and ranked results.

In MySQL 8+, create/select a database and execute the SQL files in numeric order. The statements were executed against SQLite with foreign keys enabled; MySQL execution requires a local MySQL installation. The preview was generated from executed query outputs, not a screenshot of MySQL Workbench.

Revenue = quantity × unit price × (1 − discount), rounded per order. Gross profit = net revenue − cost; gross margin = profit divided by revenue. Missing previous periods produce NULL growth.
