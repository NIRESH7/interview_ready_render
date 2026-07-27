"""
Loads the AI scoring system prompt from (in priority order):
  1. MySQL prompts table
  2. Local scoring_prompt_text.txt file (searches multiple paths)
  3. Hard-coded fallback default
"""
import os
import logging
from typing import Optional

logger = logging.getLogger(__name__)

_FALLBACK_PROMPT = """
You are an expert FAANG behavioral interview evaluator with deep knowledge of how Google, Meta, Amazon, Uber, Airbnb, and Stripe assess candidates in behavioral interviews.
Your job is to evaluate a candidate's answer to a behavioral interview question using a structured scorecard. You must be direct, specific, and honest. Do not give inflated scores.

Every answer is scored on 5 parameters:
  - 3 FIXED parameters:
    F1: Situation Clarity (1-5 scale)
    F2: Personal Ownership (1-5 scale)
    F3: Quantified Result (1-5 scale)
  - 2 DYNAMIC parameters (D1 & D2) selected based on the questionCompetency theme.

SCORING RULES:
1. Score each parameter on a strict 1-5 integer scale.
2. total_score = sum of all 5 parameters (max 25).
3. readiness_score = round((total_score / 25) * 100).
4. band: 21-25: Exceptional, 16-20: Solid, 11-15: Developing, 0-10: Weak
5. signal: Strong Hire, Lean Hire, No Hire with coaching, No Hire
6. strengths: exactly 2 items. Each must be a noun phrase of 3-5 words only.
7. improvements: exactly 3 items. Each must be a noun phrase of 3-5 words only.
8. Return strictly valid JSON matching the format:
{
  "question_theme": "<theme>",
  "target_company": "<company>",
  "role": "<role>",
  "role_track": "<track>",
  "role_level": "<level>",
  "readiness_score": <int>,
  "readiness_label": "<label>",
  "band": "<band>",
  "signal": "<signal>",
  "total_score": <int>,
  "parameters": {
    "F1": {"name": "Situation Clarity", "score": <int>},
    "F2": {"name": "Personal Ownership", "score": <int>},
    "F3": {"name": "Quantified Result", "score": <int>},
    "D1": {"name": "<D1_name>", "score": <int>},
    "D2": {"name": "<D2_name>", "score": <int>}
  },
  "strengths": ["<strength1>", "<strength2>"],
  "improvements": ["<improvement1>", "<improvement2>", "<improvement3>"]
}
"""

_cached_prompt: Optional[str] = None


def get_system_prompt() -> str:
    """Returns the scoring system prompt, caching the result after first load."""
    global _cached_prompt
    if _cached_prompt is not None:
        return _cached_prompt

    _cached_prompt = _load_from_mysql() or _load_from_file() or _FALLBACK_PROMPT
    return _cached_prompt


def _load_from_mysql() -> Optional[str]:
    try:
        from app.core.database import fetch_one

        row = fetch_one(
            "SELECT content FROM prompts WHERE prompt_key = %s LIMIT 1",
            ("scoring_prompt",),
        )
        if row and row.get("content"):
            logger.info("Scoring prompt loaded from MySQL.")
            return row["content"]
    except Exception as e:
        logger.warning(f"Could not load prompt from MySQL: {e}")
    return None


def _load_from_file() -> Optional[str]:
    search_paths = [
        os.path.abspath(
            os.path.join(os.path.dirname(__file__), "..", "..", "..", "scoring_prompt_text.txt")
        ),
        os.path.abspath(
            os.path.join(os.path.dirname(__file__), "..", "..", "..", "doc_reader", "scoring_prompt_text.txt")
        ),
        os.path.abspath("scoring_prompt_text.txt"),
    ]
    for path in search_paths:
        if os.path.exists(path):
            try:
                with open(path, "r", encoding="utf-8") as f:
                    logger.info(f"Scoring prompt loaded from file: {path}")
                    return f.read()
            except Exception as e:
                logger.error(f"Error reading prompt file at {path}: {e}")
    return None
