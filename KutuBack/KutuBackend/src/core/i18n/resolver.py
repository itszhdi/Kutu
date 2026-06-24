import logging
from typing import Iterable, Optional

from sqlalchemy.exc import InvalidRequestError
from sqlalchemy.ext.asyncio import AsyncSession

from src.core.i18n.language import Language
from src.core.i18n.translator import get_translator

logger = logging.getLogger(__name__)


async def resolve_translations(
    db: AsyncSession,
    obj: object,
    fields: Iterable[str],
    lang: Language,
    *,
    persist: bool = True,
) -> dict[str, Optional[str]]:
    """Return a dict of {field: value_in_target_lang} for one ORM row.

    For each field:
      - lang=RU              -> base column value
      - lang=EN/KK populated -> the `<field>_<lang>` column value
      - lang=EN/KK missing   -> translates the base value, writes it to the
                                `<field>_<lang>` column, and returns it.

    When `persist=True` (default) the staged writes are committed before
    returning.
    """
    field_list = list(fields)

    if lang == Language.RU:
        return {f: getattr(obj, f, None) for f in field_list}

    suffix = f"_{lang.value}"
    result: dict[str, Optional[str]] = {}
    pending: list[tuple[str, str, str]] = []  # (field, target_attr, base_text)

    for field in field_list:
        target_attr = f"{field}{suffix}"
        if not hasattr(obj, target_attr):
            result[field] = getattr(obj, field, None)
            continue

        existing = getattr(obj, target_attr)
        if existing:
            result[field] = existing
            continue

        base = getattr(obj, field, None)
        if base is None or (isinstance(base, str) and not base.strip()):
            result[field] = base
            continue

        pending.append((field, target_attr, base))

    if not pending:
        return result

    translator = get_translator()
    wrote_any = False
    for field, target_attr, base in pending:
        translated = await translator.translate(base, lang)
        result[field] = translated
        if persist and translated and translated != base:
            setattr(obj, target_attr, translated)
            wrote_any = True

    if persist and wrote_any:
        try:
            await db.commit()
        except Exception:
            logger.exception("Failed to persist translations for %s", type(obj).__name__)
            await db.rollback()

    return result


def _detach(db: AsyncSession, obj: object) -> None:
    """Remove obj from the session so later attribute mutations don't flush."""
    try:
        db.sync_session.expunge(obj)
    except (InvalidRequestError, KeyError, AssertionError):
        pass


async def localize_obj(
    db: AsyncSession,
    obj: object,
    fields: Iterable[str],
    lang: Language,
) -> object:
    """Resolve + persist translations, then overlay base attributes in memory.

    After this returns, `getattr(obj, "product_name")` (and the other fields)
    will yield the requested language's text. The object is expunged from the
    session before mutation so the in-memory overlay can never leak into a
    future commit. Already-detached objects are handled gracefully.
    """
    tr = await resolve_translations(db, obj, fields, lang)
    if lang == Language.RU:
        return obj
    _detach(db, obj)
    for field, value in tr.items():
        if value is not None:
            setattr(obj, field, value)
    return obj
