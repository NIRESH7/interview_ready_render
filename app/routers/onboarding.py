"""
Router: GET /api/v1/onboarding/options
Returns available companies, role families, tracks, and levels from MySQL.
"""
from fastapi import APIRouter, HTTPException

from app.services.question_service import distinct_values

router = APIRouter(prefix="/api/v1/onboarding", tags=["Onboarding"])

_DEFAULTS = {
    "companies": ["Google", "Meta", "Amazon", "Microsoft", "General"],
    "role_families": ["Engineering", "ProductManager", "DataScience/ML"],
    "role_tracks": ["IC", "Manager"],
    "role_levels": ["Entry", "Senior", "Staff / Manager", "Sr. Staff / Sr. Manager"],
}


@router.get("/options")
def get_onboarding_options():
    try:
        return {
            "companies": distinct_values("company_applicable") or _DEFAULTS["companies"],
            "role_families": distinct_values("role_family") or _DEFAULTS["role_families"],
            "role_tracks": distinct_values("role_track") or _DEFAULTS["role_tracks"],
            "role_levels": distinct_values("role_level") or _DEFAULTS["role_levels"],
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
