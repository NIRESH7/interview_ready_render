"""
Gemini API client — evaluates a single answer submission.
Uses model fallback chain: gemini-2.5-flash → gemini-2.0-flash → gemini-1.5-flash.
"""
import json
import logging
from typing import Any, Dict

import httpx

from .prompt_loader import get_system_prompt
from .score_normalizer import normalise_result
from app.services.competency_service import get_theme_parameters

logger = logging.getLogger(__name__)

_GEMINI_MODELS = ["gemini-2.5-flash", "gemini-2.0-flash", "gemini-1.5-flash"]


def evaluate_with_gemini(ans: Any, api_key: str) -> Dict[str, Any]:
    """Calls the Gemini API to score a single interview answer."""
    theme, d1_name, d2_name = get_theme_parameters(ans.theme)
    system_prompt = get_system_prompt()
    user_prompt = _build_user_prompt(ans, theme, d1_name, d2_name)

    last_err = None
    for model in _GEMINI_MODELS:
        try:
            url = (
                f"https://generativelanguage.googleapis.com/v1beta/"
                f"models/{model}:generateContent?key={api_key}"
            )
            payload = {
                "contents": [{"parts": [{"text": f"{system_prompt}\n\n{user_prompt}"}]}],
                "generationConfig": {"responseMimeType": "application/json"},
            }
            response = httpx.post(url, json=payload, timeout=30.0)
            response.raise_for_status()

            text = response.json()["candidates"][0]["content"]["parts"][0]["text"].strip()
            data = json.loads(_strip_code_fences(text))
            return normalise_result(data, d1_name, d2_name)

        except Exception as e:
            last_err = e
            logger.warning(f"Gemini model {model} failed: {e}")

    raise RuntimeError(
        f"All Gemini models failed to evaluate the answer. Last error: {last_err}"
    )


def _build_user_prompt(ans: Any, theme: str, d1_name: str, d2_name: str) -> str:
    return f"""
questionNo: {ans.question_id}
questionCompetency: {theme}
companyApplicable: {ans.company}
roleFamily: {ans.role_family}
roleTrack: {ans.role_track}
roleLevel: {ans.role_level}
question: {ans.question}
candidateAnswer: {ans.answer}

Evaluate using the scorecard above.
Select D1 and D2 from the questionCompetency mapping only:
D1: {d1_name}
D2: {d2_name}

Return only valid JSON. No other text.
"""


def _strip_code_fences(text: str) -> str:
    if text.startswith("```"):
        lines = text.splitlines()
        if lines[0].startswith("```"):
            lines = lines[1:]
        if lines and lines[-1].startswith("```"):
            lines = lines[:-1]
        return "\n".join(lines).strip()
    return text
