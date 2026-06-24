import uuid
from datetime import datetime

# In-memory job store. Works for a single-process dev server.
# Production would need Redis or a DB-backed job table.
JOBS: dict[str, dict] = {}


def create_job(shop_key: str, total: int) -> str:
    job_id = str(uuid.uuid4())
    JOBS[job_id] = {
        "job_id": job_id,
        "status": "running",
        "shop": shop_key,
        "total": total,
        "imported": 0,
        "items": [],
        "error": None,
        "started_at": datetime.utcnow().isoformat(),
    }
    return job_id


def update_job(
    job_id: str,
    imported: int,
    status: str = "running",
    error: str = None,
    product: dict = None,
):
    if job_id not in JOBS:
        return
    JOBS[job_id]["imported"] = imported
    JOBS[job_id]["status"] = status
    if error:
        JOBS[job_id]["error"] = error
    if product:
        JOBS[job_id]["items"].append(product)


def get_job(job_id: str) -> dict | None:
    return JOBS.get(job_id)
