"""Quick connectivity check for local MySQL."""
from __future__ import annotations

import os
import sys
from pathlib import Path

from dotenv import load_dotenv
import pymysql

ROOT = Path(__file__).resolve().parents[1]  # backend/
load_dotenv(ROOT / ".env")

host = os.getenv("MYSQL_HOST", "127.0.0.1")
port = int(os.getenv("MYSQL_PORT", "3306"))
user = os.getenv("MYSQL_USER", "root")
password = os.getenv("MYSQL_PASSWORD") or ""
database = os.getenv("MYSQL_DATABASE", "interview_db")

print(f"Connecting {user}@{host}:{port}/{database} ...")
try:
    conn = pymysql.connect(
        host=host,
        port=port,
        user=user,
        password=password,
        database=database,
        connect_timeout=5,
    )
    with conn.cursor() as cur:
        cur.execute("SELECT COUNT(*) FROM questions")
        q = cur.fetchone()[0]
        cur.execute(
            "SELECT COUNT(*) FROM prompts WHERE prompt_key=%s",
            ("scoring_prompt",),
        )
        p = cur.fetchone()[0]
    conn.close()
    print(f"OK — questions={q}, scoring_prompt_rows={p}")
except Exception as exc:
    print(f"FAIL — {type(exc).__name__}: {exc}")
    sys.exit(1)
