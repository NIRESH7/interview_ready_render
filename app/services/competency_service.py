"""
Competency theme mapping and parameter resolution.
Extracted from evaluator_service.py to keep it independently testable.
"""
from typing import Tuple

_COMPETENCY_THEMES = {
    "OWNERSHIP": ("Accountability Depth", "Proactive Initiative"),
    "EXECUTION": ("Planning & Structure", "Delivery Under Constraint"),
    "INFLUENCE": ("Stakeholder Strategy", "Sustained Buy-in"),
    "STAKEHOLDER_MANAGEMENT": ("Stakeholder Mapping & Prioritisation", "Managing Conflict Between Stakeholders"),
    "COLLABORATION": ("Individual Contribution Clarity", "Team Dynamic Handling"),
    "CONFLICT_RESOLUTION": ("Empathy & Understanding", "Resolution Quality"),
    "LEADERSHIP": ("Complexity & Judgment", "Leadership Signal"),
    "STRATEGIC_THINKING": ("Long-Term Perspective", "Pattern Recognition & Insight"),
    "CUSTOMER_FOCUS": ("User Empathy & Insight", "Customer Advocacy"),
    "PROBLEM_SOLVING": ("Problem Diagnosis", "Solution Rigour"),
    "DECISION_MAKING": ("Decision Framework", "Speed vs Accuracy Trade-off"),
    "ADAPTABILITY": ("Response to Change", "Composure Under Pressure"),
    "COMMUNICATION": ("Audience Calibration", "Clarity & Persuasion"),
    "LEARNING_AND_GROWTH": ("Honest Self-Assessment", "Behaviour Change & Application"),
    "INNOVATION": ("Originality of Approach", "Measured Risk-Taking"),
    "PEOPLE_MANAGEMENT": ("Individual Development", "Performance Management"),
}

_DEFAULT_THEME = "OWNERSHIP"


def get_theme_parameters(raw_competency: str) -> Tuple[str, str, str]:
    """
    Parses the competency string, maps to a theme, and returns
    (theme, D1_name, D2_name).
    """
    if not raw_competency:
        d1, d2 = _COMPETENCY_THEMES[_DEFAULT_THEME]
        return _DEFAULT_THEME, d1, d2

    # Take the first token when delimited by ';' or ','
    token = raw_competency
    for delimiter in [";", ","]:
        if delimiter in token:
            token = token.split(delimiter)[0]
            break

    theme = token.strip().upper()

    if theme not in _COMPETENCY_THEMES:
        # Substring match fallback
        theme = next(
            (k for k in _COMPETENCY_THEMES if k in theme or theme in k),
            _DEFAULT_THEME,
        )

    d1, d2 = _COMPETENCY_THEMES[theme]
    return theme, d1, d2
