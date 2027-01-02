from pathlib import Path

from psycopg.rows import dict_row

from database import get_connection

QUERY_PATH = Path(__file__).parent / "queries" / "skill_gaps.sql"


def get_skill_gaps(organization_id: int, *, conn=None):
    if conn is None:
        with get_connection() as db:
            return get_skill_gaps(organization_id, conn=db)

    query = QUERY_PATH.read_text(encoding="utf-8")

    with conn.cursor(row_factory=dict_row) as cur:
        cur.execute("SET LOCAL ROLE core_app")
        cur.execute(
            "SELECT set_config('app.organization_id', %s, true)",
            (str(organization_id),),
        )
        cur.execute(query)
        return cur.fetchall()