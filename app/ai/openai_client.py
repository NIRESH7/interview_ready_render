"""
OpenAI API client — evaluates a single answer submission.
Uses model fallback chain: gpt-4o-mini → gpt-4o.
Falls back to Gemini if both OpenAI models fail and GEMINI_API_KEY is set.
"""
import json
import logging
from typing import Any, Dict

import httpx

from .prompt_loader import get_system_prompt
from .score_normalizer import normalise_result
from app.services.competency_service import get_theme_parameters
from app.core.config import GEMINI_API_KEY

logger = logging.getLogger(__name__)

_OPENAI_MODELS = ["gpt-4o-mini", "gpt-4o"]
_OPENAI_URL = "https://api.openai.com/v1/chat/completions"


def evaluate_with_openai(ans: Any, api_key: str) -> Dict[str, Any]:
    """Calls the OpenAI API to score a single interview answer."""
    theme, d1_name, d2_name = get_theme_parameters(ans.theme)
    system_prompt = get_system_prompt()
    user_prompt = _build_user_prompt(ans, theme, d1_name, d2_name)

    last_err = None
    for model in _OPENAI_MODELS:
        try:
            headers = {
                "Authorization": f"Bearer {api_key}",
                "Content-Type": "application/json",
            }
            payload = {
                "model": model,
                "messages": [
                    {"role": "system", "content": system_prompt},
                    {"role": "user", "content": user_prompt},
                ],
                "response_format": {"type": "json_object"},
            }
            response = httpx.post(_OPENAI_URL, json=payload, headers=headers, timeout=30.0)
            response.raise_for_status()

            text = response.json()["choices"][0]["message"]["content"].strip()
            data = json.loads(text)
            return normalise_result(data, d1_name, d2_name)

        except Exception as e:
            last_err = e
            logger.warning(f"OpenAI model {model} failed: {e}")

    # Fallback to Gemini
    if GEMINI_API_KEY:
        logger.warning("All OpenAI models failed. Falling back to Gemini.")
        from .gemini_client import evaluate_with_gemini
        return evaluate_with_gemini(ans, GEMINI_API_KEY)

    raise RuntimeError(
        f"All OpenAI models failed to evaluate the answer. Last error: {last_err}"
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
