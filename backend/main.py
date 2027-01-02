
from fastapi import FastAPI, HTTPException
from psycopg import Error

from database import get_connection
from skill_gaps import get_skill_gaps

app = FastAPI(
    title="CORE API",
    description="Career Optimization and Resource Evolution",
    version="0.1.0",
)


@app.get("/health")
def health():
    try:
        with get_connection() as conn:
            conn.execute("SELECT 1")
    except (Error, KeyError):
        raise HTTPException(
            status_code=503,
            detail="Database unavailable",
        )

    return {"status": "ok", "database": "connected"}


@app.get("/organizations/{organization_id}/skill-gaps")
def skill_gaps(organization_id: int):
    if organization_id <= 0:
        raise HTTPException(
            status_code=400,
            detail="Invalid organization ID",
        )

    try:
        results = get_skill_gaps(organization_id)
        return {
            "organization_id": organization_id,
            "total_records": len(results),
            "skill_gaps": results,
        }
    except (Error, KeyError):
        raise HTTPException(
            status_code=503,
            detail="Unable to retrieve skill-gap data",
        )
