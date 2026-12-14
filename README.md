# SQL Portfolio

A practical SQL portfolio for internship applications built with SQLite. It demonstrates relational data modeling, data-quality constraints, analytical SQL, and clear documentation.

## Portfolio project

### [Retail Sales Analysis](projects/01-retail-sales/README.md)

An end-to-end SQLite analysis of customers, products, orders, and sales performance.

**Skills demonstrated**
- Relational schema design and foreign keys
- Joins, CTEs, subqueries, and aggregate functions
- Window functions and rankings
- Monthly trend and repeat-customer analysis
- Data validation and reproducible setup

## Quick start

Requires Python 3.10+.

```bash
python run_portfolio.py
python -m unittest discover -s tests -v
```

The scripts create `portfolio.db`, a fresh SQLite database containing the example data.

## Repository structure

```text
SQL-Portfolio/
├── projects/
│   └── 01-retail-sales/
│       ├── README.md
│       ├── schema.sql
│       ├── seed.sql
│       └── analysis.sql
├── tests/
│   └── test_portfolio.py
├── run_portfolio.py
└── README.md
```
