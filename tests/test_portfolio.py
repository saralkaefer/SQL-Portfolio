import sqlite3
import subprocess
import sys
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class PortfolioTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        subprocess.run(
            [sys.executable, str(ROOT / "run_portfolio.py")],
            check=True,
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        cls.conn = sqlite3.connect(ROOT / "portfolio.db")
        cls.conn.execute("PRAGMA foreign_keys = ON")

    @classmethod
    def tearDownClass(cls):
        cls.conn.close()

    def test_seed_row_counts(self):
        counts = {
            table: self.conn.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
            for table in ("customers", "products", "orders", "order_items")
        }
        self.assertEqual(counts, {
            "customers": 7,
            "products": 7,
            "orders": 13,
            "order_items": 19,
        })

    def test_completed_revenue_excludes_cancelled_and_processing_orders(self):
        revenue = self.conn.execute("""
            SELECT ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)), 2)
            FROM orders AS o
            JOIN order_items AS oi ON oi.order_id = o.order_id
            JOIN products AS p ON p.product_id = oi.product_id
            WHERE o.status = 'Completed'
        """).fetchone()[0]
        self.assertEqual(revenue, 846.27)

    def test_foreign_key_constraint_is_enabled(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute(
                "INSERT INTO orders (order_id, customer_id, order_date, status) "
                "VALUES (9999, 9999, '2024-06-01', 'Completed')"
            )


if __name__ == "__main__":
    unittest.main()
