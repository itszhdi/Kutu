from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
import aiosmtplib
from fastapi import HTTPException

from src.core.config import settings


async def send_email(
    recipient: str,
    subject: str,
    plain_content: str,
    html_content: str = "",
):

    message = MIMEMultipart("alternative")
    message["From"] = settings.mail_settings.smtp_user
    message["To"] = recipient
    message["Subject"] = subject

    plain_text_message = MIMEText(
        plain_content,
        "plain",
        "utf-8",
    )
    message.attach(plain_text_message)

    if html_content:
        html_message = MIMEText(
            html_content,
            "html",
            "utf-8",
        )

        message.attach(html_message)
    try:
        await aiosmtplib.send(
            message,
            hostname=settings.mail_settings.smtp_host,
            port=settings.mail_settings.smtp_port,
            username=settings.mail_settings.smtp_user,
            password=settings.mail_settings.smtp_password,
        )
        print(f"Email sent successfully to {recipient}")
    except Exception as e:
        print(f"Error sending email to {recipient}: {e}")
        raise HTTPException(
            status_code=500, detail=f"Failed to send verification email: {str(e)}"
        )
