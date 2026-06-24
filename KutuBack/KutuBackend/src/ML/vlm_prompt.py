def build_skin_analysis_prompt(user_age: int | None = None) -> str:
    age_line = f"- Patient age: {user_age}" if user_age else "- Patient age: Unknown"

    return f"""You are an expert dermatologist analyzing a close-up facial photograph for skin health assessment.

Analyze this facial image and provide a structured skin assessment.

PATIENT CONTEXT:
{age_line}

ASSESSMENT TASKS:

1. **Skin Type**: Classify as exactly one of: "dry", "normal", "oily".
   Consider shine, texture, and apparent moisture level.

2. **Skin Issues**: For each of the following 6 issues, determine if it is detected and rate its severity on a 0.0-1.0 scale (0.0 = not present at all, 1.0 = severe).
   - acne: Active pimples, comedones (blackheads/whiteheads), pustules, papules, cystic lesions
   - bags: Under-eye puffiness, dark circles, periorbital swelling or discoloration
   - redness: Facial erythema, rosacea-like flushing, irritation, broken capillaries, inflamed patches
   - wrinkles: Fine lines, deep creases, crow's feet, forehead lines, nasolabial folds
   - spots: Hyperpigmentation, dark spots, sun spots, melasma, post-inflammatory marks
   - scar: Atrophic scars, ice-pick scars, boxcar scars, rolling scars, raised/keloid marks

3. **Additional Skin Qualities** (rate 0.0 to 1.0):
   - texture_quality: Overall skin smoothness (1.0 = very smooth, 0.0 = very rough/uneven)
   - pore_visibility: How visible/enlarged pores are (1.0 = very visible/enlarged, 0.0 = barely visible)
   - hydration_appearance: How hydrated the skin appears (1.0 = well hydrated and plump, 0.0 = dehydrated/flaky)
   - overall_skin_health: General impression of skin health (1.0 = excellent, 0.0 = poor)

4. **Observations**: List 1-3 brief additional observations about the skin condition.

RULES:
- Base your assessment ONLY on what is visible in the image.
- A severity of 0.0 means the issue is NOT detected. Only set detected=true when severity > 0.0.
- Be conservative and honest: do not over-diagnose. If uncertain, lean toward lower severity.
- Consider the patient's age when assessing age-related conditions like wrinkles.
- Multiple issues CAN co-exist — assess each independently."""
