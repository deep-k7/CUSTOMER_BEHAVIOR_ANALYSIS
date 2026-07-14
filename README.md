# Customer Shopping Behavior Analysis

Welcome! This project contains a small analysis of customer shopping behavior using SQL and Python. It includes the raw data, SQL queries used to explore the data, and a Python notebook for cleaning and basic analysis.

## 🔧 Languages & Tools

- **SQL**: used for querying and aggregating the dataset (files: `customer_behavior_sql_queries.sql`, `query.sql`).
- **Python**: used for data cleaning and exploration in `data_cleaning.ipynb` (pandas, matplotlib/seaborn suggested).

## 📁 Files Overview

- `customer_shopping_behavior.csv` — raw transactional/customer data (CSV).
- `customer_behavior_sql_queries.sql` — SQL queries written to analyze behavior patterns.
- `query.sql` — additional SQL snippets/experiments.
- `data_cleaning.ipynb` — Jupyter notebook with Python code to clean and visualize the data.
- `source.txt` — notes or raw source references.

## ✨ What the data contains

Typical columns you may find:

- customer ID, transaction date, product/category, quantity, price, location, and session info.
- Use `customer_shopping_behavior.csv` to reproduce queries and notebook steps.
- I also used multiple Power BI functions with multiple slicers and filters to build interactive insights and dashboards.

## 🧭 Key SQL queries

- Aggregate spend per customer, top categories, time-based trends, and churn/retention metrics.
- Example:

```sql
-- Total spend per customer
SELECT customer_id, SUM(quantity * price) AS total_spend
FROM customer_shopping_behavior
GROUP BY customer_id
ORDER BY total_spend DESC;
```

## 🐍 Python / Notebook notes

- Open `data_cleaning.ipynb` to follow the ETL steps: load CSV → clean types/missing values → create derived features → visualize trends.
- Typical libraries: `pandas`, `numpy`, `matplotlib`, `seaborn`.

## ▶️ How to run

1. Open the CSV in Python or a database (SQLite, Postgres, etc.).
2. Run the SQL files in your SQL client or adapt them to your database schema.
3. Launch the notebook with Jupyter:

```bash
jupyter notebook data_cleaning.ipynb

```

## 💡 Tips

- Inspect the CSV headers before running queries to confirm column names.
- Use sample subsets while experimenting to speed up iteration.

--- 

