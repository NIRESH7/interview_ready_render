"""
FastAPI application factory.
Registers CORS middleware and mounts all routers.
All business logic lives in routers/ and services/.
"""
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.core.database import ensure_schema
from app.routers import onboarding, questions, assessment

app = FastAPI(title="FAANG Behavioral Interview Evaluator API")


@app.on_event("startup")
def on_startup() -> None:
    ensure_schema()


app.add_middleware(
    CORSMiddleware,
    allow_origin_regex=(
        r"^https?://(localhost|127\.0\.0\.1)(:\d+)?$"
        r"|^https://[a-z0-9-]+\.netlify\.app$"
        r"|^https?://apiscoregenerator\.trmr\.in$"
        r"|^https?://([a-z0-9-]+\.)?trmr\.in$"
    ),
    allow_credentials=True,
    allow_methods=["GET", "POST", "OPTIONS"],
    allow_headers=["*"],
)

app.include_router(onboarding.router)
app.include_router(questions.router)
app.include_router(assessment.router)


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=3028, reload=True) 