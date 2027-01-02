import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "backend"))

from database import get_connection
from skill_gaps import get_skill_gaps

setup = (ROOT / "tests" / "007_skill_gaps_test.sql").read_text(
    encoding="utf-8-sig"
)
seed = setup.split("SET LOCAL ROLE core_app;")[0].strip()
seed = seed.removeprefix("BEGIN;").strip()

expected = {
    "TEST-1": "below_target",
    "TEST-2": "meets_target",
    "TEST-3": "no_verified_evidence",
    "TEST-4": "no_verified_evidence",
    "TEST-5": "no_verified_evidence",
}

with get_connection() as conn:
    try:
        conn.execute(seed)
        org_id = int(
            conn.execute(
                "SELECT current_setting('app.organization_id')"
            ).fetchone()[0]
        )

        rows = get_skill_gaps(org_id, conn=conn)
        actual = {row["employee_code"]: row["gap_status"] for row in rows}

        assert len(rows) == 5, f"Expected 5 rows, got {len(rows)}"
        assert actual == expected, f"Unexpected results: {actual}"
        print("PASS: all five skill-gap classifications matched")
    finally:
        conn.rollback()