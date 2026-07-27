"""
Shared post-processing logic for AI evaluation responses.
Both Gemini and OpenAI clients call normalise_result() after parsing JSON
to enforce score rules, readiness labels, bands, and fallback strengths/improvements.

This eliminates ~80 lines of duplicated code that previously existed in both clients.
"""
from typing import Any, Dict


_FALLBACK_STRENGTHS = [
    "Structured logical articulation",
    "Professional communication style",
    "Clear problem definition",
]
_FALLBACK_IMPROVEMENTS = [
    "Unpacked complexity dimensions",
    "Ambiguous timeline markers",
    "Limited alternative options evaluation",
]


def normalise_result(
    data: Dict[str, Any],
    d1_name: str,
    d2_name: str,
) -> Dict[str, Any]:
    """
    Enforces scoring rules on a raw AI JSON response:
      - Recalculates total_score and readiness_score from parameter scores
      - Derives readiness_label, band, and signal from scores
      - Enforces correct parameter names (F1–F3 fixed, D1/D2 dynamic)
      - Fills in fallback strengths/improvements if AI returned fewer than required
    """
    params = data.get("parameters", {})

    f1 = int(params.get("F1", {}).get("score", 1))
    f2 = int(params.get("F2", {}).get("score", 1))
    f3 = int(params.get("F3", {}).get("score", 1))
    d1 = int(params.get("D1", {}).get("score", 1))
    d2 = int(params.get("D2", {}).get("score", 1))

    total_score = f1 + f2 + f3 + d1 + d2
    readiness_score = round((total_score / 25) * 100)

    data["total_score"] = total_score
    data["readiness_score"] = readiness_score

    # Readiness label
    if readiness_score >= 80:
        data["readiness_label"] = "Interview Ready"
    elif readiness_score >= 60:
        data["readiness_label"] = "Almost There"
    elif readiness_score >= 40:
        data["readiness_label"] = "Not Bad! Keep Improving"
    else:
        data["readiness_label"] = "Needs More Practice"

    # Band and signal
    if 21 <= total_score <= 25:
        data["band"] = "Exceptional"
        data["signal"] = "Strong Hire"
    elif 16 <= total_score <= 20:
        data["band"] = "Solid"
        data["signal"] = "Lean Hire"
    elif 11 <= total_score <= 15:
        data["band"] = "Developing"
        data["signal"] = "No Hire with coaching"
    else:
        data["band"] = "Weak"
        data["signal"] = "No Hire"

    # Enforce parameter names
    data["parameters"]["F1"]["name"] = "Situation Clarity"
    data["parameters"]["F2"]["name"] = "Personal Ownership"
    data["parameters"]["F3"]["name"] = "Quantified Result"
    data["parameters"]["D1"]["name"] = d1_name
    data["parameters"]["D2"]["name"] = d2_name

    # Pad strengths/improvements with fallbacks if needed
    strengths = list(data.get("strengths", []))[:2]
    for s in _FALLBACK_STRENGTHS:
        if len(strengths) >= 2:
            break
        if s not in strengths:
            strengths.append(s)
    data["strengths"] = strengths

    improvements = list(data.get("improvements", []))[:3]
    for imp in _FALLBACK_IMPROVEMENTS:
        if len(improvements) >= 3:
            break
        if imp not in improvements:
            improvements.append(imp)
    data["improvements"] = improvements

    return data
