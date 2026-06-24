import asyncio
import logging
from typing import Optional

from src.core.i18n.language import Language
from src.core.i18n.transliterator import cyrillic_to_latin_kk

logger = logging.getLogger(__name__)

# deep_translator returns ~5000-char chunks per call; longer text is rejected.
_MAX_CHARS = 4500


class TranslationService:
    """Russian -> EN/KK via Google's free public endpoint.

    Kazakh output from Google is Cyrillic; we transliterate it to the 2021
    Latin alphabet before returning. On any translator error we log and
    fall back to the source text so callers never see a 500.
    """

    def __init__(self, source: str = "ru") -> None:
        self._source = source

    async def translate(self, text: Optional[str], target: Language) -> Optional[str]:
        if text is None:
            return None
        stripped = text.strip()
        if not stripped or target == Language.RU:
            return text

        try:
            translated = await asyncio.to_thread(self._translate_sync, text, target)
        except Exception as exc:  # noqa: BLE001 — degrade gracefully
            logger.warning(
                "Translation failed (target=%s, len=%d): %s", target.value, len(text), exc
            )
            return text

        if target == Language.KK and translated:
            translated = cyrillic_to_latin_kk(translated)
        return translated

    def _translate_sync(self, text: str, target: Language) -> str:
        # Lazy import keeps the module importable without deep_translator
        # installed (e.g. inside tests that mock get_translator).
        from deep_translator import GoogleTranslator
        from deep_translator.exceptions import TranslationNotFound

        translator = GoogleTranslator(source=self._source, target=target.value)
        if len(text) <= _MAX_CHARS:
            result = translator.translate(text)
            if result is None:
                raise TranslationNotFound("empty result")
            return result

        # Long-text path: split on paragraph boundaries to stay within chunk limit.
        chunks = _split_for_translation(text, _MAX_CHARS)
        return "".join(translator.translate(chunk) or "" for chunk in chunks)


def _split_for_translation(text: str, limit: int) -> list[str]:
    parts: list[str] = []
    remaining = text
    while len(remaining) > limit:
        cut = remaining.rfind("\n", 0, limit)
        if cut <= 0:
            cut = remaining.rfind(" ", 0, limit)
        if cut <= 0:
            cut = limit
        parts.append(remaining[:cut])
        remaining = remaining[cut:]
    if remaining:
        parts.append(remaining)
    return parts


_singleton: Optional[TranslationService] = None


def get_translator() -> TranslationService:
    global _singleton
    if _singleton is None:
        _singleton = TranslationService()
    return _singleton
