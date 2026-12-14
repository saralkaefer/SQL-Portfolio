from pathlib import Path
import sqlite3


ROOT = Path(__file__).resolve().parent
PROJECT = ROOT / "projects" / "01-retail-sales"
DATABASE = ROOT / "portfolio.db"


def execute_sql(conn: sqlite3.Connection, filename: Path) -> None:
    conn.executescript(filename.read_text(encoding="utf-8"))


def main() -> None:
    if DATABASE.exists():
        DATABASE.unlink()

    conn = sqlite3.connect(DATABASE)
    conn.execute("PRAGMA foreign_keys = ON")
    try:
        execute_sql(conn, PROJECT / "schema.sql")
        execute_sql(conn, PROJECT / "seed.sql")

        print(f"Created {DATABASE.name}")
        print(
            f"{conn.execute('SELECT COUNT(*) FROM customers').fetchone()[0]} customers, "
            f"{conn.execute('SELECT COUNT(*) FROM products').fetchone()[0]} products, "
            f"{conn.execute('SELECT COUNT(*) FROM orders').fetchone()[0]} orders"
        )
    finally:
        conn.close()


if __name__ == "__main__":
    main()
