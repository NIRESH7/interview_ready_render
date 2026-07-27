"""
Question filtering service — MySQL query logic for
GET /api/v1/questions/filter.
"""
from typing import Any, Dict, List, Optional

from app.core.database import fetch_all

_REQUIRED_COUNT = 3

_SELECT = """
SELECT
  question_id AS questionID,
  question,
  company_applicable AS companyApplicable,
  role_family AS roleFamily,
  role_level AS roleLevel,
  role_track AS roleTrack,
  prep_mode AS prepMode,
  question_competency AS questionCompetency,
  assessment_question_number AS assessmentQuestionNumber
FROM questions
"""


def get_filtered_questions(
    company: str,
    role_family: str,
    role_level: str,
    role_track: str,
) -> List[Dict[str, Any]]:
    """
    Returns 3 questions filtered by the provided criteria.
    Falls back progressively to General company, then role family, then all.
    """
    selected = _fetch_top(
        company=company,
        role_family=role_family,
        role_level=role_level,
        role_track=role_track,
    )

    if len(selected) < _REQUIRED_COUNT:
        selected = _fetch_top(
            company="General",
            role_family=role_family,
            role_level=role_level,
            role_track=role_track,
        )

    if len(selected) < _REQUIRED_COUNT:
        selected = _fetch_top(role_family=role_family)

    if len(selected) < _REQUIRED_COUNT:
        selected = _fetch_top()

    return selected


def _fetch_top(
    company: Optional[str] = None,
    role_family: Optional[str] = None,
    role_level: Optional[str] = None,
    role_track: Optional[str] = None,
) -> List[Dict[str, Any]]:
    clauses: List[str] = []
    params: List[Any] = []

    if company is not None:
        clauses.append("company_applicable = %s")
        params.append(company)
    if role_family is not None:
        clauses.append("role_family = %s")
        params.append(role_family)
    if role_level is not None:
        clauses.append("role_level = %s")
        params.append(role_level)
    if role_track is not None:
        clauses.append("role_track = %s")
        params.append(role_track)

    where = f"WHERE {' AND '.join(clauses)}" if clauses else ""
    sql = (
        f"{_SELECT} {where} "
        "ORDER BY assessment_question_number ASC "
        f"LIMIT {_REQUIRED_COUNT}"
    )
    return fetch_all(sql, params)


def distinct_values(column: str) -> List[str]:
    allowed = {
        "company_applicable",
        "role_family",
        "role_level",
        "role_track",
    }
    if column not in allowed:
        raise ValueError(f"Invalid column: {column}")
    rows = fetch_all(
        f"SELECT DISTINCT {column} AS value FROM questions "
        f"WHERE {column} IS NOT NULL AND {column} <> '' "
        f"ORDER BY {column} ASC"
    )
    return [str(r["value"]) for r in rows if r.get("value")]
