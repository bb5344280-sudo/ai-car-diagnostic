"""SQLite database setup with PostgreSQL-ready schema design.

Phase 1 uses Python's built-in sqlite3 to avoid extra driver overhead while
keeping SQL portable for PostgreSQL migration via DATABASE_URL in cloud deployments.
"""

from __future__ import annotations

import sqlite3
from pathlib import Path
from app.config import settings


def _sqlite_path() -> Path:
    url = settings.database_url
    if url.startswith("sqlite:///"):
        return Path(url.replace("sqlite:///", "", 1))
    return Path("./ai_car_diagnostic.db")


def get_connection() -> sqlite3.Connection:
    path = _sqlite_path()
    path.parent.mkdir(parents=True, exist_ok=True)
    conn = sqlite3.connect(str(path), check_same_thread=False)
    conn.row_factory = sqlite3.Row
    return conn


def init_db() -> None:
    conn = get_connection()
    try:
        conn.executescript(
            """
            CREATE TABLE IF NOT EXISTS diagnostic_sessions (
                id TEXT PRIMARY KEY,
                created_at TEXT NOT NULL,
                mode TEXT NOT NULL,
                manufacturer TEXT NOT NULL,
                model TEXT NOT NULL,
                year INTEGER NOT NULL,
                engine TEXT,
                fuel_type TEXT,
                displacement TEXT,
                complaint TEXT,
                operating_conditions TEXT,
                recent_repairs TEXT,
                dtc_codes_json TEXT NOT NULL,
                symptoms_json TEXT NOT NULL,
                observed_readings_json TEXT NOT NULL,
                data_source TEXT NOT NULL
            );
            """
        )
        conn.commit()
    finally:
        conn.close()
