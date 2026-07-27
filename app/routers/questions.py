"""
Router: GET /api/v1/questions/filter
"""
from fastapi import APIRouter, HTTPException
from app.services.question_service import get_filtered_questions

router = APIRouter(prefix="/api/v1/questions", tags=["Questions"])


@router.get("/filter")
def filter_questions(
    company: str,
    role_family: str,
    role_level: str,
    role_track: str,
):
    try:
        questions = get_filtered_questions(
            company=company,
            role_family=role_family,
            role_level=role_level,
            role_track=role_track,
        )
        if not questions:
            raise HTTPException(status_code=404, detail="No questions found in database.")
        return questions
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
