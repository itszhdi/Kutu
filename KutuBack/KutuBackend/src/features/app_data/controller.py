from fastapi import APIRouter, Depends, Query
from src.database.depends import DBSession
from src.entities import User
from src.features.app_data.repository import PolicyRepository
from src.features.app_data.service import (
    get_policy_service,
    send_support_message_service,
)
from src.features.app_data.model import PolicyRead, SupportRequest
from src.features.auth.service import get_current_user

appDataRouter = APIRouter(prefix="/app", tags=["App Data"])


@appDataRouter.get("/policy-by-lang", response_model=PolicyRead)
async def get_app_policy(
    db: DBSession, lang: str = Query(..., description="Language code (ru, en, kk)")
):
    repo = PolicyRepository(db)
    return await get_policy_service(repo, lang)


@appDataRouter.put("/update")
async def get_app_policy(db: DBSession):
    pass


@appDataRouter.post("/contact")
async def submit_support_contact(
    request: SupportRequest,
    current_user: User = Depends(get_current_user),
):
    await send_support_message_service(user_email=current_user.email, data=request)
    return {"status": "success", "message": "Message sent successfully"}
