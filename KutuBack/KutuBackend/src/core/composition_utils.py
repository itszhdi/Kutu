"""
Utilities for matching INCI ingredient names against OCR-scanned composition text.

OCR scanning of product labels introduces common errors:
  - character substitutions  (l → 1, o → 0, rn → m)
  - dropped or doubled letters  (retinol → retiol, salicylic → salicyllic)
  - merged words  (salicylic acid → salicylicacid)

normalize_composition() removes punctuation noise and stray digits.
fuzzy_inci_match() checks each INCI name against the composition at the
word level using difflib.SequenceMatcher, so a 1-2 character OCR error
does not prevent a match.
"""

import re
from difflib import SequenceMatcher
from typing import List


def normalize_composition(text: str) -> str:
    """
    Normalize OCR-scanned INCI composition text for matching.

    Steps:
    - lowercase
    - remove parenthetical notes  e.g. "(and)" or "(CI 77891)"
    - strip punctuation except hyphens  (hyphens appear in INCI names)
    - remove isolated digit tokens  (stray OCR noise like "1" or "77")
    - collapse whitespace
    """
    text = text.lower()
    text = re.sub(r"\([^)]*\)", " ", text)       # remove parenthetical notes
    text = re.sub(r"[^\w\s\-]", " ", text)       # strip punctuation except hyphen
    text = re.sub(r"(?<!\w)\d+(?!\w)", " ", text) # remove isolated digits
    text = re.sub(r"\s+", " ", text).strip()
    return text


def fuzzy_inci_match(
    inci: str,
    comp_words: List[str],
    threshold: float = 0.82,
) -> bool:
    """
    Check whether an INCI name appears in a list of composition words,
    tolerating single-character OCR errors (substitution, insertion, deletion).

    Algorithm:
      1. Fast path — exact substring in the joined word list.
      2. Single-word INCI: compare similarity against every composition word
         of similar length (length difference ≤ 2).
      3. Multi-word INCI (e.g. "salicylic acid"): every INCI word must have
         at least one sufficiently similar composition word.

    Args:
        inci:       lowercase INCI name, possibly multi-word.
        comp_words: list of lowercase words from normalize_composition().split().
        threshold:  minimum SequenceMatcher ratio; 0.82 accepts 1-char errors
                    in names as short as 6 characters.

    Returns True if the INCI name is found (possibly with OCR noise).
    """
    if not inci or not comp_words:
        return False

    # 1. Fast path: exact substring match in joined composition
    comp_text = " ".join(comp_words)
    if inci in comp_text:
        return True

    inci_words = inci.split()

    if len(inci_words) == 1:
        iw = inci_words[0]
        return any(
            SequenceMatcher(None, iw, w).ratio() >= threshold
            for w in comp_words
            if abs(len(iw) - len(w)) <= 2
        )

    # Multi-word INCI: every word must fuzzy-match at least one composition word
    for iw in inci_words:
        if not any(
            SequenceMatcher(None, iw, w).ratio() >= threshold
            for w in comp_words
            if abs(len(iw) - len(w)) <= 2
        ):
            return False
    return True
