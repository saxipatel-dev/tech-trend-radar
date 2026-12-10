import os
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
DEFAULT_DB_PATH = BASE_DIR / "data" / "trends.db"

# Algolia's HN search API, no key needed
HN_SEARCH_URL = "https://hn.algolia.com/api/v1/search_by_date"

# skip stories with almost no votes, they're mostly noise
MIN_POINTS = int(os.getenv("MIN_POINTS", "5"))

PAGE_SIZE = 500
MAX_PAGES = 10
REQUEST_TIMEOUT = 15


def get_db_path():
    # read at call time so tests can point it somewhere else
    return os.getenv("DB_PATH", str(DEFAULT_DB_PATH))
