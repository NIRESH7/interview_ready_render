"""
MySQL connection helpers.
Import `get_connection` / `fetch_all` / `fetch_one` / `execute` where needed.
"""
from __future__ import annotations

from contextlib import contextmanager
from typing import Any, Dict, Iterable, Iterator, List, Optional, Sequence, Tuple

import pymysql
from pymysql.cursors import DictCursor

from .config import (
    MYSQL_DATABASE,
    MYSQL_HOST,
    MYSQL_PASSWORD,
    MYSQL_PORT,
    MYSQL_USER,
)


def _connect(**overrides: Any) -> pymysql.connections.Connection:
    params = {
        "host": MYSQL_HOST,
        "port": MYSQL_PORT,
        "user": MYSQL_USER,
        "password": MYSQL_PASSWORD,
        "database": MYSQL_DATABASE,
        "charset": "utf8mb4",
        "cursorclass": DictCursor,
        "autocommit": False,
    }
    params.update(overrides)
    return pymysql.connect(**params)


@contextmanager
def get_connection(**overrides: Any) -> Iterator[pymysql.connections.Connection]:
    conn = _connect(**overrides)
    try:
        yield conn
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


def fetch_all(sql: str, params: Optional[Sequence[Any]] = None) -> List[Dict[str, Any]]:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(sql, params or ())
            return list(cur.fetchall())


def fetch_one(sql: str, params: Optional[Sequence[Any]] = None) -> Optional[Dict[str, Any]]:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(sql, params or ())
            return cur.fetchone()


def execute(sql: str, params: Optional[Sequence[Any]] = None) -> int:
    with get_connection() as conn:
        with conn.cursor() as cur:
            affected = cur.execute(sql, params or ())
            return int(affected)


def executemany(sql: str, rows: Iterable[Tuple[Any, ...]]) -> int:
    with get_connection() as conn:
        with conn.cursor() as cur:
            affected = cur.executemany(sql, list(rows))
            return int(affected)


def ensure_schema() -> None:
    """
    Soft startup check — tables should already exist via
    scripts/01_create_database.sql. This only verifies connectivity.
    """
    fetch_one("SELECT 1 AS ok")
