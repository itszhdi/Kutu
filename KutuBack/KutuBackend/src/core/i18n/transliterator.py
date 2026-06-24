"""Cyrillic Kazakh -> Latin Kazakh (2021 official alphabet).

Reference: Decree of the President of the Republic of Kazakhstan No. 137,
April 2021. The alphabet uses the diacritics Ä, Ö, Ü, Ğ, Ñ, Ş and the
macron Ū. Russian-only letters that may appear in mixed text (Ё, Ц, Ч, Щ,
Ъ, Ь, Э, Ю, Я) are mapped to their conventional digraphs so transliterated
output stays readable.
"""

# Single-character mapping for lowercase. Uppercase is derived via .upper().
_BASE_MAP: dict[str, str] = {
    "а": "a",
    "ә": "ä",
    "б": "b",
    "в": "v",
    "г": "g",
    "ғ": "ğ",
    "д": "d",
    "е": "e",
    "ж": "j",
    "з": "z",
    "и": "i",
    "й": "i",
    "к": "k",
    "қ": "q",
    "л": "l",
    "м": "m",
    "н": "n",
    "ң": "ñ",
    "о": "o",
    "ө": "ö",
    "п": "p",
    "р": "r",
    "с": "s",
    "т": "t",
    "у": "u",
    "ұ": "ū",
    "ү": "ü",
    "ф": "f",
    "х": "h",
    "һ": "h",
    "ы": "y",
    "і": "i",
    "э": "e",
    # Russian-only letters retained for mixed text
    "ё": "yo",
    "ц": "ts",
    "ч": "ch",
    "ш": "ş",
    "щ": "şç",
    "ю": "iu",
    "я": "ia",
    # Soft/hard signs are dropped
    "ъ": "",
    "ь": "",
}


def _build_map() -> dict[str, str]:
    full: dict[str, str] = {}
    for cyr, lat in _BASE_MAP.items():
        full[cyr] = lat
        upper_cyr = cyr.upper()
        if not lat:
            full[upper_cyr] = ""
        elif len(lat) == 1:
            full[upper_cyr] = lat.upper()
        else:
            # Title-case digraph so "ЯБЛОКО" -> "IABLOKO" reads naturally
            full[upper_cyr] = lat[0].upper() + lat[1:]
    return full


_MAP = _build_map()


def cyrillic_to_latin_kk(text: str) -> str:
    if not text:
        return text
    return "".join(_MAP.get(ch, ch) for ch in text)
