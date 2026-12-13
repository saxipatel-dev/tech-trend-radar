import sqlite3
from pathlib import Path

from pipeline.config import get_db_path

SCHEMA_FILE = Path(__file__).parent / "schema.sql"


def get_connection(db_path=None):
    path = db_path or get_db_path()
    if path != ":memory:":
        Path(path).parent.mkdir(parents=True, exist_ok=True)

    # check_same_thread=False because FastAPI may use the connection from another thread
    conn = sqlite3.connect(path, check_same_thread=False)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON")
    return conn


def init_db(conn):
    conn.executescript(SCHEMA_FILE.read_text())
    conn.commit()
