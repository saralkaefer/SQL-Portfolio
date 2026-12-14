# Retail Sales Analysis

## Business question

How did the fictional retail business perform, and which customers and products created the most value?

## Dataset

The SQLite database models:

- **customers**: customer profiles and acquisition channel
- **products**: catalog items and unit prices
- **orders**: completed and cancelled customer purchases
- **order_items**: product quantities and discounts for each order

## Data model

```text
customers 1 ─── M orders M ─── M order_items M ─── 1 products
```

Primary and foreign keys enforce relationships, while checks prevent negative quantities and invalid order statuses.

## Key analysis

[analysis.sql](analysis.sql) answers:

1. Net revenue and units sold
2. Revenue by product category
3. Top products ranked with a window function
4. Monthly sales trends and month-over-month growth
5. Repeat customers
6. Revenue concentration by customer

## Run

From the repository root:

```bash
python run_portfolio.py
sqlite3 portfolio.db < projects/01-retail-sales/analysis.sql
```

SQLite CLI can also open the database interactively:

```bash
sqlite3 portfolio.db
.tables
```
