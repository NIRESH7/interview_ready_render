"""
Router: POST /api/v1/assessment/evaluate
"""
from fastapi import APIRouter, HTTPException
from app.schemas.assessment_schemas import AssessmentRequest
from app.services.evaluator_service import evaluate_answers

router = APIRouter(prefix="/api/v1/assessment", tags=["Assessment"])


@router.post("/evaluate")
def evaluate_assessment(payload: AssessmentRequest):
    try:
        return evaluate_answers(payload.answers)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
