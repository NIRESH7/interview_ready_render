"""
Pydantic request/response schemas for the assessment endpoint.
Keeps data validation logic separate from routing and business logic.
"""
from typing import List
from pydantic import BaseModel


class AnswerSubmission(BaseModel):
    question_id: int
    question: str
    theme: str
    company: str
    role_family: str
    role_track: str
    role_level: str
    answer: str


class AssessmentRequest(BaseModel):
    answers: List[AnswerSubmission]
