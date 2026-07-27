"""
Generate scripts/03_insert_questions_and_prompt.sql from:
  1) Question Bank Excel → FreeAssessment sheet (ALL rows)
  2) scoring_prompt_text.txt → prompts.scoring_prompt

Usage (from backend folder):
  py -3 scripts/generate_insert_sql.py
  # or with explicit paths:
  py -3 scripts/generate_insert_sql.py --excel "../../Question Bank - Behavior Round 1.xlsx"
"""
from __future__ import annotations

import argparse
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BACKEND = SCRIPT_DIR.parent
PAGE1 = BACKEND.parent.parent
DEFAULT_EXCEL = PAGE1 / "Question Bank - Behavior Round 1.xlsx"
DEFAULT_PROMPT = PAGE1 / "scoring_prompt_text.txt"
OUT_PATH = SCRIPT_DIR / "03_insert_questions_and_prompt.sql"


def sql_escape(value: str) -> str:
    return value.replace("\\", "\\\\").replace("'", "''")


def load_free_assessment_questions(excel_path: Path) -> list[tuple]:
    try:
        import openpyxl
    except ImportError as exc:
        raise SystemExit(
            "openpyxl required. pip install -r requirements-seed.txt"
        ) from exc

    if not excel_path.exists():
        raise SystemExit(f"Excel not found: {excel_path}")

    wb = openpyxl.load_workbook(excel_path, data_only=True)
    if "FreeAssessment" not in wb.sheetnames:
        raise SystemExit(
            f"'FreeAssessment' sheet missing. Sheets: {wb.sheetnames}"
        )

    sheet = wb["FreeAssessment"]
    rows = list(sheet.iter_rows(values_only=True))
    if not rows:
        raise SystemExit("FreeAssessment sheet is empty.")

    headers = [str(c).strip() if c is not None else "" for c in rows[0]]
    col = {name: i for i, name in enumerate(headers) if name}
    print("FreeAssessment headers:", headers)

    required = [
        "assessmentQuestionID",
        "question",
        "companyApplicable",
        "roleFamily",
        "roleLevel",
        "roleTrack",
        "assessmentMode",
        "assessmentQuestionNumber",
        "questionCompetency",
    ]
    missing = [h for h in required if h not in col]
    if missing:
        raise SystemExit(f"Missing columns: {missing}")

    def get_val(row, name: str, default: str = "") -> str:
        idx = col[name]
        if idx >= len(row):
            return default
        val = row[idx]
        return str(val).strip() if val is not None else default

    records: list[tuple] = []
    for r_idx, row in enumerate(rows[1:], start=2):
        if not any(c is not None and str(c).strip() for c in row):
            continue
        try:
            q_id = int(float(get_val(row, "assessmentQuestionID")))
            q_num_raw = get_val(row, "assessmentQuestionNumber")
            q_num = int(float(q_num_raw)) if q_num_raw else 1
        except Exception as e:
            print(f"Row {r_idx}: skip — {e}")
            continue

        question = get_val(row, "question")
        if not question:
            print(f"Row {r_idx}: skip — empty question")
            continue

        records.append(
            (
                q_id,
                question,
                get_val(row, "companyApplicable"),
                get_val(row, "roleFamily"),
                get_val(row, "roleLevel"),
                get_val(row, "roleTrack"),
                get_val(row, "assessmentMode") or "Free Assessment",
                q_num,
                get_val(row, "questionCompetency"),
            )
        )

    wb.close()
    return records


def write_sql(
    records: list[tuple],
    prompt: str,
    out_path: Path,
    database: str = "interview_db",
) -> None:
    lines: list[str] = [
        "-- ===========================================================================",
        "-- Seed ALL FreeAssessment questions + system prompt (MySQL only)",
        "-- Generated from: Question Bank - Behavior Round 1.xlsx → FreeAssessment",
        "-- and scoring_prompt_text.txt",
        "--",
        f"-- Target database: {database}",
        "-- Prerequisites: create tables first (01_create_database.sql or prod_01_...)",
        "--",
        f"--   mysql -u USER -p {database} < {out_path.name}",
        "--",
        "-- Regenerate:",
        f"--   py -3 scripts/generate_insert_sql.py --database {database} --out {out_path.as_posix()}",
        "-- ===========================================================================",
        "",
        f"USE {database};",
        "",
        f"-- FreeAssessment question count: {len(records)}",
        "INSERT INTO questions (",
        "  question_id, question, company_applicable, role_family,",
        "  role_level, role_track, prep_mode, assessment_question_number,",
        "  question_competency",
        ") VALUES",
    ]

    value_rows = []
    for qid, question, company, family, level, track, prep, num, competency in records:
        value_rows.append(
            "  ({qid}, '{question}', '{company}', '{family}', "
            "'{level}', '{track}', '{prep}', {num}, '{competency}')".format(
                qid=qid,
                question=sql_escape(question),
                company=sql_escape(company),
                family=sql_escape(family),
                level=sql_escape(level),
                track=sql_escape(track),
                prep=sql_escape(prep),
                num=num,
                competency=sql_escape(competency),
            )
        )
    lines.append(",\n".join(value_rows))
    lines.extend(
        [
            "ON DUPLICATE KEY UPDATE",
            "  question = VALUES(question),",
            "  company_applicable = VALUES(company_applicable),",
            "  role_family = VALUES(role_family),",
            "  role_level = VALUES(role_level),",
            "  role_track = VALUES(role_track),",
            "  prep_mode = VALUES(prep_mode),",
            "  assessment_question_number = VALUES(assessment_question_number),",
            "  question_competency = VALUES(question_competency);",
            "",
            "-- System / scoring prompt (prompt_key MUST be: scoring_prompt)",
            "INSERT INTO prompts (prompt_key, content)",
            f"VALUES ('scoring_prompt', '{sql_escape(prompt)}')",
            "ON DUPLICATE KEY UPDATE content = VALUES(content);",
            "",
            "SELECT COUNT(*) AS question_count FROM questions;",
            "SELECT prompt_key, CHAR_LENGTH(content) AS prompt_chars "
            "FROM prompts WHERE prompt_key = 'scoring_prompt';",
            "",
        ]
    )
    out_path.write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--excel", type=Path, default=DEFAULT_EXCEL)
    parser.add_argument("--prompt", type=Path, default=DEFAULT_PROMPT)
    parser.add_argument("--out", type=Path, default=OUT_PATH)
    parser.add_argument(
        "--database",
        default="interview_db",
        help="MySQL database name for USE ...; (e.g. apiscoregenerator)",
    )
    args = parser.parse_args()

    if not args.prompt.exists():
        raise SystemExit(f"Prompt file not found: {args.prompt}")

    records = load_free_assessment_questions(args.excel)
    if not records:
        raise SystemExit("No FreeAssessment questions found.")

    prompt = args.prompt.read_text(encoding="utf-8")
    write_sql(records, prompt, args.out, database=args.database)

    print(f"Wrote {args.out}")
    print(f"Database: {args.database}")
    print(f"Questions inserted in SQL: {len(records)}")
    print(f"Prompt chars: {len(prompt)}")
    print(f"File size: {args.out.stat().st_size} bytes")


if __name__ == "__main__":
    main()
