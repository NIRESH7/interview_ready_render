"""
Seed MySQL with assessment questions (from Excel) and the scoring prompt.

Preferred usage (from backend folder):

  pip install -r requirements-seed.txt
  python scripts/02_seed_questions.py \\
    --excel "/path/to/Question Bank - Behavior Round 1.xlsx" \\
    --prompt "/path/to/scoring_prompt_text.txt"

Also works as:

  python db_seeder.py --excel ... --prompt ...
"""
from __future__ import annotations

import argparse
import os
import sys

from dotenv import load_dotenv

_BACKEND_ROOT = os.path.abspath(os.path.dirname(__file__))
if _BACKEND_ROOT not in sys.path:
    sys.path.insert(0, _BACKEND_ROOT)

load_dotenv(os.path.join(_BACKEND_ROOT, ".env"))

from app.core.database import execute, executemany, get_connection  # noqa: E402


def _default_excel_path() -> str:
    return os.path.abspath(
        os.path.join(
            _BACKEND_ROOT,
            "..",
            "..",
            "Question Bank - Behavior Round 1.xlsx",
        )
    )


def _default_prompt_path() -> str:
    return os.path.abspath(
        os.path.join(_BACKEND_ROOT, "..", "..", "scoring_prompt_text.txt")
    )


def load_questions_from_excel(excel_path: str) -> list[tuple]:
    try:
        import openpyxl
    except ImportError as exc:
        raise SystemExit(
            "openpyxl is required. Install with: pip install -r requirements-seed.txt"
        ) from exc

    if not os.path.exists(excel_path):
        raise SystemExit(f"Excel file not found: {excel_path}")

    wb = openpyxl.load_workbook(excel_path, data_only=True)
    if "FreeAssessment" not in wb.sheetnames:
        raise SystemExit(
            f"'FreeAssessment' sheet not found. Sheets: {wb.sheetnames}"
        )

    sheet = wb["FreeAssessment"]
    rows = list(sheet.iter_rows(values_only=True))
    if not rows:
        raise SystemExit("Excel sheet is empty.")

    headers = [str(cell).strip() if cell is not None else "" for cell in rows[0]]
    col_map = {name: i for i, name in enumerate(headers) if name}
    print("Headers:", headers)

    def get_val(row, col_name: str, default: str = "") -> str:
        idx = col_map.get(col_name)
        if idx is not None and idx < len(row):
            val = row[idx]
            return str(val).strip() if val is not None else default
        return default

    records: list[tuple] = []
    for r_idx, row in enumerate(rows[1:], start=2):
        if not any(cell is not None for cell in row):
            continue
        try:
            q_id_str = get_val(row, "assessmentQuestionID")
            if not q_id_str:
                continue
            q_id = int(float(q_id_str))
            q_num_str = get_val(row, "assessmentQuestionNumber")
            q_num = int(float(q_num_str)) if q_num_str else 1
        except Exception as e:
            print(f"Row {r_idx}: skip — {e}")
            continue

        records.append(
            (
                q_id,
                get_val(row, "question"),
                get_val(row, "companyApplicable"),
                get_val(row, "roleFamily"),
                get_val(row, "roleLevel"),
                get_val(row, "roleTrack"),
                get_val(row, "assessmentMode"),
                q_num,
                get_val(row, "questionCompetency"),
            )
        )

    return records


def seed_questions(records: list[tuple], replace: bool = True) -> int:
    if not records:
        print("No question records to insert.")
        return 0

    if replace:
        execute("DELETE FROM questions")
        print("Cleared existing questions.")

    sql = """
        INSERT INTO questions (
          question_id, question, company_applicable, role_family,
          role_level, role_track, prep_mode, assessment_question_number,
          question_competency
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
        ON DUPLICATE KEY UPDATE
          question = VALUES(question),
          company_applicable = VALUES(company_applicable),
          role_family = VALUES(role_family),
          role_level = VALUES(role_level),
          role_track = VALUES(role_track),
          prep_mode = VALUES(prep_mode),
          assessment_question_number = VALUES(assessment_question_number),
          question_competency = VALUES(question_competency)
    """
    count = executemany(sql, records)
    print(f"Upserted {len(records)} questions (affected rows reported: {count}).")
    return len(records)


def seed_prompt(prompt_path: str) -> None:
    if not os.path.exists(prompt_path):
        print(f"Prompt file not found (skipped): {prompt_path}")
        return

    with open(prompt_path, "r", encoding="utf-8") as f:
        content = f.read()

    execute(
        """
        INSERT INTO prompts (prompt_key, content)
        VALUES (%s, %s)
        ON DUPLICATE KEY UPDATE content = VALUES(content)
        """,
        ("scoring_prompt", content),
    )
    print("Scoring prompt upserted into prompts table.")


def main(argv: list[str] | None = None) -> None:
    parser = argparse.ArgumentParser(description="Seed MySQL interview_db")
    parser.add_argument(
        "--excel",
        default=os.getenv("QUESTION_EXCEL_PATH", _default_excel_path()),
        help="Path to Question Bank Excel file",
    )
    parser.add_argument(
        "--prompt",
        default=os.getenv("SCORING_PROMPT_PATH", _default_prompt_path()),
        help="Path to scoring_prompt_text.txt",
    )
    parser.add_argument(
        "--no-replace",
        action="store_true",
        help="Do not delete existing questions before insert (upsert only)",
    )
    parser.add_argument(
        "--questions-only",
        action="store_true",
        help="Seed questions only (skip prompt)",
    )
    parser.add_argument(
        "--prompt-only",
        action="store_true",
        help="Seed prompt only (skip questions)",
    )
    args = parser.parse_args(argv)

    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("SELECT DATABASE() AS db")
            row = cur.fetchone()
            print(f"Connected to MySQL database: {row['db']}")

    if not args.prompt_only:
        records = load_questions_from_excel(args.excel)
        seed_questions(records, replace=not args.no_replace)

    if not args.questions_only:
        seed_prompt(args.prompt)

    print("Done.")


if __name__ == "__main__":
    main()
