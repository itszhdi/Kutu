from enum import Enum
from typing import Annotated, Optional

from fastapi import Depends, Header, Query


class Language(str, Enum):
    RU = "ru"
    EN = "en"
    KK = "kk"

    @classmethod
    def from_code(cls, code: Optional[str]) -> "Language":
        if not code:
            return cls.RU
        normalized = code.split(",")[0].split(";")[0].split("-")[0].strip().lower()
        try:
            return cls(normalized)
        except ValueError:
            return cls.RU


def parse_language(
    accept_language: Optional[str] = Header(default=None, alias="Accept-Language"),
    lang: Optional[str] = Query(
        default=None, description="Language override: ru, en, kk"
    ),
) -> Language:
    return Language.from_code(lang or accept_language)


CurrentLang = Annotated[Language, Depends(parse_language)]
