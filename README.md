# Relational Database & BI Analytics Dashboard

## Project Overview

An end-to-end e-commerce analytics project using PostgreSQL, SQL, Python, and Power BI to investigate sales performance, customer behavior, and operational efficiency.

The project transforms raw transactional data into actionable business insights through relational database design, SQL analysis, exploratory data analysis, and interactive BI dashboards.

## Business Objectives

- Analyze sales and product category performance.
- Evaluate order fulfillment and delivery performance.
- Identify regional delivery bottlenecks.
- Compare seller-level operational performance.
- Investigate process variability and validate operational metrics.

## Tech Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Relational database management |
| SQL | Data loading, validation, querying, and business analysis |
| Power BI | Interactive dashboards and reporting |
| DAX | KPI calculations |
| Python | Exploratory data analysis and metric validation |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical analysis |
| Matplotlib | Data visualization |

## Dataset

Olist Brazilian E-Commerce Public Dataset.

Nine relational tables were imported into PostgreSQL:

- Customers
- Orders
- Order Items
- Order Payments
- Order Reviews
- Products
- Sellers
- Geolocation
- Product Category Translation

The database contains 1,550,922 records across the nine tables.

## Data Loading & Quality Checks

| Script | Purpose |
|---|---|
| `01_database_check.sql` | Confirm the database connection and list existing tables |
| `02_create_tables.sql` | Create the nine tables |
| `03_import_csv.sql` | Load the raw CSV files from `data/raw/` |
| `04_data_validation.sql` | Compare loaded row counts with the source files (1,550,922 in total) |
| `05_data_quality_checks.sql` | Check missing timestamps, timestamps in the wrong order, orders without items or payments, and out-of-range values |
| `06_review_duplicate_analysis.sql` | Investigate duplicated review IDs |
| `07`–`09` | Check key candidates for nulls and duplicates, then add primary keys |
| `10`–`11` | Check for orphan records, then add foreign keys |

## Database Design

The PostgreSQL database includes primary key and foreign key constraints to maintain relational integrity.

Key relationships include:

- Orders → Customers
- Order Items → Orders
- Order Items → Products
- Order Items → Sellers
- Order Payments → Orders
- Order Reviews → Orders

Composite primary keys were used where individual columns were not unique, such as `(review_id, order_id)` in order reviews.

Products → Product Category Translation has no foreign key, because some product categories have no English translation (found in `10_foreign_key_precheck.sql`). The category analysis falls back to the Portuguese name for these.

## SQL Analysis

SQL analyses included:

- Order status distribution
- Monthly sales performance
- Product category revenue analysis
- Regional delivery performance
- Seller sales performance
- Seller delivery performance
- Operational bottleneck analysis
- Process duration and variability analysis

Techniques used:

`JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`, `CTE`, `CASE WHEN`, `FILTER`, `PERCENTILE_CONT`, aggregate functions and window functions.

## Key Findings

### Sales Performance

- Health & Beauty generated approximately R$1.23 million in delivered product sales.
- Watches & Gifts generated approximately R$1.17 million.
- Bed, Bath & Table had the highest number of delivered orders among the analyzed categories.

### Delivery Performance

- 96,478 orders reached delivered status.
- The cancellation rate was approximately 0.63%.
- 7,826 delivered orders arrived after the estimated delivery date, a late delivery rate of 8.11%.
- Carrier-to-customer delivery was the longest operational stage, averaging 9.33 days.

### Regional Performance

- Alagoas (AL) had the highest observed late delivery rate among the analyzed states, at 23.93%.
- São Paulo (SP) accounted for the largest number of late deliveries, with 2,386 orders.

### Process Variability

The delivery stages showed different levels of variability:

| Stage | Mean | Median | P90 |
|---|---:|---:|---:|
| Purchase to Approval | 0.43 days | 0.01 days | 1.44 days |
| Approval to Carrier | 2.85 days | 1.85 days | 6.02 days |
| Carrier to Customer | 9.33 days | 7.10 days | 18.90 days |

## Python EDA

The notebook `notebooks/operational_eda.ipynb` was used to:

- Load the orders table and convert the lifecycle timestamps.
- Calculate the duration of each delivery stage: mean, median, standard deviation, P90, maximum, and orders over 30 days.
- Independently validate the SQL stage averages.
- Visualize delivery time distributions using boxplots.

The three operational stage averages matched the corresponding SQL results when rounded to two decimal places.

## Power BI Dashboard

The Power BI report contains three pages:

1. **Executive Overview**
   - Total orders
   - Delivered orders
   - Product revenue
   - Average order value
   - Cancellation rate
   - Average delivery time
   - Monthly revenue trend

2. **Delivery & Operations**
   - Delivery performance by state
   - Late delivery rate
   - Operational stage duration
   - Seller delivery performance

3. **Product & Customer Analysis**
   - Revenue by product category
   - Orders by state
   - Payment method distribution
   - Customer review distribution

### Screenshots

**Executive Overview**

![Executive Overview](reports/Screenshots/01_Overview_ss.png)

**Delivery & Operations**

![Delivery & Operations](reports/Screenshots/02_Delivery&Operations_ss.png)

**Product & Customer Analysis**

![Product & Customer Analysis](reports/Screenshots/03_Product&CustomerAnalysis_ss.png)

**Data model**

![Data model relationships](reports/Screenshots/Relationships.png)

## How to Run

1. Download the Olist dataset from Kaggle and place the nine CSV files in `data/raw/`.
2. Run the scripts in `sql/` in numerical order against an empty PostgreSQL database.
3. Open `notebooks/operational_eda.ipynb` and run all cells.
4. Open `reports/eCommerce Dashboard.pbix` in Power BI Desktop and point the data source to your database.

## Repository Structure

```text
ecommerce-relational-database-bi-dashboard/
│
├── sql/                         # 01–19: setup, loading, validation, keys and analyses
├── notebooks/
│   └── operational_eda.ipynb
├── reports/
│   ├── eCommerce Dashboard.pbix
│   └── Screenshots/
├── data/raw/                    # Olist CSV files (not included, see How to Run)
└── README.md
```

## Conclusion

This project demonstrates an end-to-end analytics workflow, combining relational database design, SQL-based business analysis, Python exploratory data analysis, and interactive Power BI reporting to identify business performance patterns and operational bottlenecks.
