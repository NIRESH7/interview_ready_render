"""
Assessment evaluation orchestrator.
Delegates to the appropriate AI client based on available API keys,
runs evaluations in parallel, then aggregates results.
"""
import logging
from concurrent.futures import ThreadPoolExecutor
from typing import Any, Dict, List

from app.core.config import OPENAI_API_KEY, GEMINI_API_KEY

logger = logging.getLogger(__name__)


def evaluate_answers(answers: List[Any]) -> Dict[str, Any]:
    """
    Evaluates all 3 answers in parallel using OpenAI (primary) or Gemini (fallback).
    Returns the aggregated assessment result.
    """
    if OPENAI_API_KEY:
        from app.ai.openai_client import evaluate_with_openai
        evaluator = lambda ans: evaluate_with_openai(ans, OPENAI_API_KEY)
    elif GEMINI_API_KEY:
        from app.ai.gemini_client import evaluate_with_gemini
        evaluator = lambda ans: evaluate_with_gemini(ans, GEMINI_API_KEY)
    else:
        raise ValueError(
            "No API keys found. Please set OPENAI_API_KEY or GEMINI_API_KEY."
        )

    with ThreadPoolExecutor(max_workers=3) as executor:
        results = list(executor.map(evaluator, answers))

    return _aggregate(results)


def _aggregate(results: List[Dict[str, Any]]) -> Dict[str, Any]:
    """Aggregates per-question results into an overall assessment summary."""
    total_score = sum(r["total_score"] for r in results)
    avg_readiness = (
        int(sum(r["readiness_score"] for r in results) / len(results))
        if results else 0
    )

    overall_label = _readiness_label(avg_readiness)
    avg_total_per_question = total_score / len(results) if results else 0
    overall_band, overall_signal = _band_and_signal(avg_total_per_question)

    # Deduplicated strengths and improvements
    all_strengths = [s for r in results for s in r.get("strengths", [])]
    all_improvements = [i for r in results for i in r.get("improvements", [])]
    unique_strengths = list(dict.fromkeys(all_strengths))[:2]
    unique_improvements = list(dict.fromkeys(all_improvements))[:3]

    return {
        "overall_readiness_score": avg_readiness,
        "overall_readiness_label": overall_label,
        "overall_band": overall_band,
        "overall_signal": overall_signal,
        "overall_total_score": total_score,
        "overall_max_score": len(results) * 25,
        "results": results,
        "overall_strengths": unique_strengths,
        "overall_improvements": unique_improvements,
    }


def _readiness_label(score: int) -> str:
    if score >= 80:
        return "Interview Ready"
    if score >= 60:
        return "Almost There"
    if score >= 40:
        return "Not Bad! Keep Improving"
    return "Needs More Practice"


def _band_and_signal(avg_score: float) -> tuple[str, str]:
    if 21 <= avg_score <= 25:
        return "Exceptional", "Strong Hire"
    if 16 <= avg_score <= 20:
        return "Solid", "Lean Hire"
    if 11 <= avg_score <= 15:
        return "Developing", "No Hire with coaching"
    return "Weak", "No Hire"
