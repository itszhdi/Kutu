import logging

from fastapi import HTTPException, status
from src.features.app_data.model import PolicyRead, SupportRequest
from src.features.app_data.repository import PolicyRepository
from src.mailing.send_email import send_email

logger = logging.getLogger(__name__)


async def get_policy_service(repo: PolicyRepository, lang: str) -> PolicyRead:
    logger.debug("Fetching legal policy for lang=%s", lang)
    try:
        policy = await repo.get_by_language(lang)

        if not policy:
            logger.info("Policy not found for lang=%s, falling back to lang=ru", lang)
            if lang != "ru":
                policy = await repo.get_by_language("ru")

        if not policy:
            logger.info("Policy not found for lang=%s or fallback lang=ru", lang)
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail=f"Policy not found for language '{lang}' or fallback 'ru'",
            )

        logger.info("Policy returned for lang=%s (served_lang may differ)", lang)
        return PolicyRead.model_validate(policy)

    except HTTPException:
        raise
    except Exception as e:
        logger.error("Unexpected error fetching policy for lang=%s: %s", lang, str(e))
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail="Internal server error while fetching policy",
        )


async def send_support_message_service(user_email: str, data: SupportRequest) -> None:
    """Сервис для обработки и отправки сообщения в техподдержку"""
    logger.debug(
        f"Processing support request from {user_email}, category: {data.category}"
    )

    target_email = "kutu.app.services@gmail.com"
    subject = f"Обращение в поддержку: {data.category} | Kutu App"

    plain_content = (
        f"Новое обращение в службу поддержки.\n\n"
        f"От пользователя: {user_email}\n"
        f"Категория: {data.category}\n\n"
        f"Сообщение:\n{data.message}"
    )

    html_content = f"""
    <html>
        <body style="font-family: Arial, sans-serif; color: #333; line-height: 1.6;">
            <div style="max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #eee; border-radius: 10px;">
                <h2 style="color: #2c3e50; border-bottom: 2px solid #eee; padding-bottom: 10px;">Новое обращение в поддержку</h2>
                <p><strong>Пользователь:</strong> <a href="mailto:{user_email}">{user_email}</a></p>
                <p><strong>Категория:</strong> {data.category}</p>
                <div style="background-color: #f9f9f9; padding: 15px; border-radius: 5px; margin-top: 20px;">
                    <p style="margin-top: 0;"><strong>Сообщение:</strong></p>
                    <p style="white-space: pre-wrap;">{data.message}</p>
                </div>
            </div>
        </body>
    </html>
    """

    try:
        await send_email(
            recipient=target_email,
            subject=subject,
            plain_content=plain_content,
            html_content=html_content,
        )
        logger.info(f"Support email sent successfully from {user_email}")
    except Exception as e:
        logger.error(f"Failed to send support email from {user_email}: {str(e)}")
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail="Failed to send support message",
        )
