"""Tests for the multilingual translation pipeline.

Covers:
1. Cyrillic Kazakh -> Latin Kazakh transliteration (2021 alphabet).
2. Language enum + parser dependency.
3. resolve_translations behavior (cached / missing / RU passthrough / no-op
   when source is empty / safe persistence on commit failure).
"""

import asyncio
from types import SimpleNamespace
from unittest.mock import AsyncMock, MagicMock, patch

import pytest

from src.core.i18n.language import Language, parse_language
from src.core.i18n.resolver import resolve_translations
from src.core.i18n.transliterator import cyrillic_to_latin_kk


# ---------------------------------------------------------------------------
# Transliterator
# ---------------------------------------------------------------------------
class TestTransliterator:
    def test_basic_word(self):
        assert cyrillic_to_latin_kk("Қазақстан") == "Qazaqstan"

    def test_diacritics(self):
        assert cyrillic_to_latin_kk("Әдемі") == "Ädemi"
        assert cyrillic_to_latin_kk("ғылым") == "ğylym"
        assert cyrillic_to_latin_kk("Өмір") == "Ömir"
        assert cyrillic_to_latin_kk("Ұлы") == "Ūly"
        assert cyrillic_to_latin_kk("Үй") == "Üi"
        assert cyrillic_to_latin_kk("ңой") == "ñoi"

    def test_phrase(self):
        assert cyrillic_to_latin_kk("Қазақстан Республикасы") == "Qazaqstan Respublikasy"

    def test_uppercase_digraph_title_cases(self):
        assert cyrillic_to_latin_kk("Яблоко") == "Iabloko"

    def test_empty_safe(self):
        assert cyrillic_to_latin_kk("") == ""

    def test_preserves_non_cyrillic(self):
        assert cyrillic_to_latin_kk("100% pure Қазақ") == "100% pure Qazaq"


# ---------------------------------------------------------------------------
# Language enum / dependency
# ---------------------------------------------------------------------------
class TestLanguage:
    @pytest.mark.parametrize(
        "code,expected",
        [
            ("ru", Language.RU),
            ("en", Language.EN),
            ("kk", Language.KK),
            ("EN", Language.EN),
            ("kk-KZ", Language.KK),
            ("en-US,en;q=0.9", Language.EN),
            (None, Language.RU),
            ("", Language.RU),
            ("fr", Language.RU),
        ],
    )
    def test_from_code(self, code, expected):
        assert Language.from_code(code) == expected

    def test_query_overrides_header(self):
        assert parse_language(accept_language="en", lang="kk") == Language.KK

    def test_header_used_when_no_query(self):
        assert parse_language(accept_language="kk", lang=None) == Language.KK

    def test_default_is_ru(self):
        assert parse_language(accept_language=None, lang=None) == Language.RU


# ---------------------------------------------------------------------------
# Resolver
# ---------------------------------------------------------------------------
def _make_db():
    db = MagicMock()
    db.commit = AsyncMock()
    db.rollback = AsyncMock()
    return db


class TestResolveTranslations:
    def test_ru_returns_base_values_unchanged(self):
        obj = SimpleNamespace(
            product_name="Очищающий гель",
            product_name_en=None,
            product_name_kk=None,
        )
        db = _make_db()

        result = asyncio.run(
            resolve_translations(db, obj, ["product_name"], Language.RU)
        )

        assert result == {"product_name": "Очищающий гель"}
        db.commit.assert_not_awaited()

    def test_returns_cached_translation_without_api_call(self):
        obj = SimpleNamespace(
            product_name="Очищающий гель",
            product_name_en="Cleansing gel",
            product_name_kk=None,
        )
        db = _make_db()

        with patch("src.core.i18n.resolver.get_translator") as get_translator_mock:
            translator = MagicMock()
            translator.translate = AsyncMock()
            get_translator_mock.return_value = translator

            result = asyncio.run(
                resolve_translations(db, obj, ["product_name"], Language.EN)
            )

        assert result == {"product_name": "Cleansing gel"}
        translator.translate.assert_not_awaited()
        db.commit.assert_not_awaited()

    def test_translates_and_persists_when_missing(self):
        obj = SimpleNamespace(
            product_name="Очищающий гель",
            product_name_en=None,
            product_name_kk=None,
        )
        db = _make_db()

        translator = MagicMock()
        translator.translate = AsyncMock(return_value="Cleansing gel")

        with patch("src.core.i18n.resolver.get_translator", return_value=translator):
            result = asyncio.run(
                resolve_translations(db, obj, ["product_name"], Language.EN)
            )

        assert result == {"product_name": "Cleansing gel"}
        assert obj.product_name_en == "Cleansing gel"
        translator.translate.assert_awaited_once()
        db.commit.assert_awaited_once()

    def test_skips_blank_source_text(self):
        obj = SimpleNamespace(
            description="",
            description_en=None,
            description_kk=None,
        )
        db = _make_db()
        translator = MagicMock()
        translator.translate = AsyncMock()

        with patch("src.core.i18n.resolver.get_translator", return_value=translator):
            result = asyncio.run(
                resolve_translations(db, obj, ["description"], Language.KK)
            )

        assert result == {"description": ""}
        translator.translate.assert_not_awaited()
        db.commit.assert_not_awaited()

    def test_rolls_back_on_commit_failure(self):
        obj = SimpleNamespace(
            product_name="Очищающий гель",
            product_name_en=None,
            product_name_kk=None,
        )
        db = _make_db()
        db.commit.side_effect = RuntimeError("connection lost")
        translator = MagicMock()
        translator.translate = AsyncMock(return_value="Cleansing gel")

        with patch("src.core.i18n.resolver.get_translator", return_value=translator):
            result = asyncio.run(
                resolve_translations(db, obj, ["product_name"], Language.EN)
            )

        assert result == {"product_name": "Cleansing gel"}
        db.rollback.assert_awaited_once()
