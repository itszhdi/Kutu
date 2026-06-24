import io
import asyncio
from PIL import Image
from pydantic import BaseModel

from google import genai
from google.genai import types

from src.core.config import settings
from src.ML.vlm_prompt import build_skin_analysis_prompt


class VLMIssueAssessment(BaseModel):
    issue_name: str
    detected: bool
    confidence: float
    severity: float


class VLMSkinAnalysis(BaseModel):
    skin_type: str
    skin_type_confidence: float
    issues: list[VLMIssueAssessment]
    texture_quality: float
    pore_visibility: float
    hydration_appearance: float
    overall_skin_health: float
    observations: list[str]


# Lazy-initialized client
_client: genai.Client | None = None


def _get_client() -> genai.Client:
    global _client
    if _client is None:
        _client = genai.Client(api_key=settings.vlm_settings.gemini_api_key)
    return _client


def _prepare_image_bytes(image_path: str, max_size: int = 1024) -> bytes:
    """Resize image and return as JPEG bytes for the API."""
    img = Image.open(image_path).convert("RGB")
    w, h = img.size
    if max(w, h) > max_size:
        scale = max_size / max(w, h)
        img = img.resize((int(w * scale), int(h * scale)), Image.LANCZOS)
    buf = io.BytesIO()
    img.save(buf, format="JPEG", quality=90)
    return buf.getvalue()


async def analyze_skin_with_vlm(
    image_path: str,
    user_age: int | None = None,
) -> VLMSkinAnalysis | None:
    """
    Send face image to Gemini for skin analysis.
    Returns None on any failure (timeout, API error, parse error).
    """
    vlm_cfg = settings.vlm_settings

    if not vlm_cfg.vlm_enabled or not vlm_cfg.gemini_api_key:
        return None

    try:
        client = _get_client()
        prompt = build_skin_analysis_prompt(user_age)
        image_bytes = _prepare_image_bytes(image_path)

        response = await asyncio.wait_for(
            client.aio.models.generate_content(
                model=vlm_cfg.gemini_model,
                contents=[
                    types.Content(
                        parts=[
                            types.Part.from_text(text=prompt),
                            types.Part.from_bytes(
                                data=image_bytes,
                                mime_type="image/jpeg",
                            ),
                        ]
                    )
                ],
                config=types.GenerateContentConfig(
                    response_mime_type="application/json",
                    response_schema=VLMSkinAnalysis,
                    temperature=0.1,
                ),
            ),
            timeout=vlm_cfg.vlm_timeout,
        )

        parsed = VLMSkinAnalysis.model_validate_json(response.text)
        return parsed

    except asyncio.TimeoutError:
        print(f"VLM timeout after {vlm_cfg.vlm_timeout}s — falling back to CNN only")
        return None
    except Exception as e:
        print(f"VLM error: {e} — falling back to CNN only")
        return None
