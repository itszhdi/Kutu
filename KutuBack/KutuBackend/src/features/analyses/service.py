import json
import logging
import math
import asyncio
from typing import Optional

from src.entities import Progress

logger = logging.getLogger(__name__)

from src.ML.inference import analyze_image_sync
from src.ML.vlm_client import analyze_skin_with_vlm
from src.ML.ensemble import merge_analyses
from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException
from pathlib import Path

from src.core.i18n import Language, resolve_translations
from src.features.analyses.model import SkinDetailsRequest, SkinTypeRequest
from src.features.analyses.repository import (
    create_analyse_with_skins,
    get_all_skin_types_repo,
    get_analyses_history_repo,
    get_user_care_with_cosmetics_repo,
    update_analyse_details,
    get_latest_analyse_raw,
    upsert_today_progress,
)


from src.ML.inference import STRENGTH_GROUPS

# Two threshold/severity modes depending on data source:
# - CNN-only: raw softmax probs (sum=1, uniform=0.167), threshold 0.20
# - Merged (CNN+VLM): calibrated 0-1 independent scale, threshold 0.15
CONCERN_THRESHOLD_SOFTMAX = 0.20
CONCERN_THRESHOLD_MERGED = 0.15


def _concern_severity_softmax(probability: float) -> int:
    """
    Convert softmax issue probability to a health score.
    Calibrated for raw softmax (6-class, uniform=0.167).
    """
    p = max(0.0, min(1.0, probability))
    raw = 1.0 / (1.0 + math.exp(5.0 * (p - 0.38)))
    return max(10, min(75, int(10 + raw * 65)))


def _concern_severity_merged(probability: float) -> int:
    """
    Convert merged (calibrated 0-1) probability to a health score.
    """
    p = max(0.0, min(1.0, probability))
    raw = 1.0 / (1.0 + math.exp(5.5 * (p - 0.35)))
    return max(10, min(75, int(10 + raw * 65)))


def _compute_strengths(
    probs: dict,
    age_relevant: dict,
    detected_concerns: set,
    skin_type: str,
) -> list:
    """
    Derive meaningful strengths from the absence of related issues
    and from skin type characteristics.
    """
    strengths = []

    for group_name, related_issues in STRENGTH_GROUPS.items():
        # "Hydrated skin" is derived from skin type, not issue absence
        if group_name == "Hydrated skin":
            if skin_type == "normal":
                strengths.append({"name": group_name, "score": 88})
            elif skin_type == "oily":
                strengths.append({"name": group_name, "score": 78})
            # dry skin -> not a hydration strength
            continue

        # Only consider age-relevant issues
        relevant = [i for i in related_issues if age_relevant.get(i, True)]
        if not relevant:
            continue

        # A group is a strength only if NONE of its issues are concerns
        if any(i in detected_concerns for i in relevant):
            continue

        # Score based on how low the probabilities are (lower = healthier)
        avg_prob = sum(probs.get(i, 0.0) for i in relevant) / len(relevant)
        group_score = max(70, min(92, int(92 - avg_prob * 120)))

        strengths.append({"name": group_name, "score": group_score})

    return sorted(strengths, key=lambda x: x["score"], reverse=True)


async def analyze_and_score_skin(
    processed_file_path: Path, user_age: Optional[int] = None
):
    logger.debug(
        "Starting skin analysis for path=%s, user_age=%s", processed_file_path, user_age
    )
    image_path = str(processed_file_path)

    # Run CNN and VLM in parallel
    cnn_task = asyncio.to_thread(analyze_image_sync, image_path, user_age=user_age)
    vlm_task = analyze_skin_with_vlm(image_path, user_age=user_age)

    results = await asyncio.gather(cnn_task, vlm_task, return_exceptions=True)

    cnn_result = results[0]
    vlm_result = results[1]

    # CNN failure is fatal
    if isinstance(cnn_result, Exception):
        logger.error(
            "CNN analysis failed for path=%s: %s", processed_file_path, str(cnn_result)
        )
        raise cnn_result
    # VLM failure is non-fatal
    if isinstance(vlm_result, Exception):
        logger.info(
            "VLM analysis failed (non-fatal) for path=%s: %s",
            processed_file_path,
            str(vlm_result),
        )
        vlm_result = None
    else:
        logger.debug(
            "Both CNN and VLM analyses completed for path=%s", processed_file_path
        )

    # Merge CNN + VLM into calibrated probabilities
    merged = merge_analyses(cnn_result, vlm_result)

    skin_type = merged["skin_type"]
    probs = merged["issues_probabilities"]
    age_relevant = merged.get("age_relevant", {})
    analysis_sources = merged.get("analysis_sources", ["cnn"])
    is_merged = merged.get("is_merged", False)

    logger.debug(
        "Analysis merged: skin_type=%s, sources=%s, is_merged=%s",
        skin_type,
        analysis_sources,
        is_merged,
    )

    # Pick threshold and severity function based on data source
    threshold = CONCERN_THRESHOLD_MERGED if is_merged else CONCERN_THRESHOLD_SOFTMAX
    severity_fn = _concern_severity_merged if is_merged else _concern_severity_softmax

    # Build concerns
    concerns = []
    detected_concern_names = set()

    for issue_name, probability in probs.items():
        if not age_relevant.get(issue_name, True):
            continue
        if probability >= threshold:
            score = severity_fn(probability)
            concerns.append({"name": issue_name.capitalize(), "score": score})
            detected_concern_names.add(issue_name)

    concerns.sort(key=lambda x: x["score"])

    # Derive strengths from groups of low-probability issues + skin type
    strengths = _compute_strengths(
        probs, age_relevant, detected_concern_names, skin_type
    )

    # If VLM provided hydration data, enhance the "Hydrated skin" strength
    hydration = merged.get("hydration_appearance")
    if hydration is not None:
        for s in strengths:
            if s["name"] == "Hydrated skin":
                s["score"] = max(65, min(92, int(hydration * 92)))

    # Overall: start at 82, subtract penalty per concern
    overall_score = 82
    for c in concerns:
        penalty = (75 - c["score"]) * 0.4
        overall_score -= penalty
    overall_score = max(25, min(82, int(overall_score)))

    result = {
        "overall_score": overall_score,
        "skin_type": skin_type,
        "strengths": strengths,
        "concerns": concerns,
        "analysis_sources": analysis_sources,
    }

    # Include VLM-exclusive observations if available
    if "vlm_observations" in merged:
        result["vlm_observations"] = merged["vlm_observations"]
    if "texture_quality" in merged:
        result["texture_quality"] = merged["texture_quality"]
    if "pore_visibility" in merged:
        result["pore_visibility"] = merged["pore_visibility"]
    if "hydration_appearance" in merged:
        result["hydration_appearance"] = merged["hydration_appearance"]

    logger.info(
        "Skin analysis complete: overall_score=%d, skin_type=%s, concerns=%d, strengths=%d",
        overall_score,
        skin_type,
        len(concerns),
        len(strengths),
    )
    return result


def _parse_skin_names(raw_input) -> list[str]:
    if raw_input is None:
        return []
    if isinstance(raw_input, str):
        return [x.strip() for x in raw_input.split(",")]
    return list(raw_input)


async def create_analyse_with_skin_type(
    db: AsyncSession, user_id: int, user_data: SkinTypeRequest
):
    skin_names = _parse_skin_names(user_data.skin_name)
    logger.debug(
        "Creating analyse with skin types for user_id=%s: %s", user_id, skin_names
    )
    analyse = await create_analyse_with_skins(db, user_id, skin_names)
    logger.info(
        "Analyse created with skin types for user_id=%s: analyse_id=%s, skin_types=%s",
        user_id,
        analyse.analyse_id,
        skin_names,
    )
    return {
        "status": "success",
        "message": "Analyse created",
        "analyse_id": analyse.analyse_id,
    }


async def update_skin_details(
    db: AsyncSession, analyse_id: int, user_data: SkinDetailsRequest
):
    logger.debug(
        "Updating skin details for analyse_id=%s: allergies=%s, has_comment=%s",
        analyse_id,
        bool(user_data.allergies),
        bool(user_data.comment),
    )
    characteristics = None
    if user_data.allergies is not None:
        characteristics = {"allergies": user_data.allergies}

    await update_analyse_details(db, analyse_id, characteristics, user_data.comment)
    logger.info("Skin details updated for analyse_id=%s", analyse_id)
    return {"status": "success", "message": "Skin details updated"}


async def get_all_skin_types_service(
    db: AsyncSession, lang: Language = Language.RU
):
    logger.debug("Fetching all skin types for lang=%s", lang.value)
    skin_types = await get_all_skin_types_repo(db)

    result = []
    for skin in skin_types:
        tr = await resolve_translations(db, skin, ["skin_name"], lang)
        result.append(
            {
                "skin_id": skin.skin_id,
                "name": tr["skin_name"],
                "photo": skin.skin_photo,
            }
        )

    logger.info("Returned %d skin types for lang=%s", len(result), lang.value)
    return result


async def get_user_history_service(db: AsyncSession, user_id: int):
    logger.debug("Fetching analysis history for user_id=%s", user_id)
    analyses, all_care = await asyncio.gather(
        get_analyses_history_repo(db, user_id),
        get_user_care_with_cosmetics_repo(db, user_id),
    )

    logger.debug(
        "Loaded %d analyses and %d care items for user_id=%s",
        len(analyses),
        len(all_care),
        user_id,
    )

    history_list = []
    for idx, ana in enumerate(analyses):
        try:
            ml_data = (
                json.loads(ana.blip_caption)
                if ana.blip_caption and ana.blip_caption != "None"
                else {}
            )
        except Exception as e:
            logger.error(
                "Failed to parse ML data for analyse_id=%s, user_id=%s: %s",
                ana.analyse_id,
                user_id,
                str(e),
            )
            ml_data = {}

        care_at_time = []
        for c in all_care:
            if idx == 0 or c.start_usage <= ana.created_at:
                if c.cosmetic:
                    cosmetic_data = {
                        "cosmetic_id": c.cosmetic.cosmetic_id,
                        "product_name": c.cosmetic.product_name,
                        "photo": c.cosmetic.photo,
                    }
                elif c.user_cosmetic:
                    cosmetic_data = {
                        "cosmetic_id": c.user_cosmetic.user_cosmetic_id,
                        "product_name": c.user_cosmetic.product_name,
                        "photo": c.user_cosmetic.photo or "",
                    }
                else:
                    continue

                care_at_time.append(
                    {
                        "care_id": c.care_id,
                        "step": c.step,
                        "period": c.period,
                        "start_usage": c.start_usage,
                        "cosmetic": cosmetic_data,
                    }
                )

        history_list.append(
            {
                "analyse_id": ana.analyse_id,
                "created_at": ana.created_at,
                "overall_score": ml_data.get("overall_score", 0),
                "skin_type_ml": ml_data.get("skin_type", "Unknown"),
                "ml_result": ml_data,
                "selected_skin_conditions": [s.skin_name for s in ana.skin_conditions],
                "care": care_at_time,
            }
        )

    logger.info(
        "Analysis history built for user_id=%s: %d entries", user_id, len(history_list)
    )
    return {"analyses": history_list}


async def save_weekly_skin_rating(db: AsyncSession, user_id: int, rating: int) -> dict:

    logger.debug(
        "Processing weekly skin rating for user_id=%s, rating=%d", user_id, rating
    )
    user_score = rating * 10
    ml_score = 0
    skin_type_str = "Unknown"

    latest_analyse = await get_latest_analyse_raw(db, user_id)
    if latest_analyse and latest_analyse.blip_caption:
        try:
            ml_data = json.loads(latest_analyse.blip_caption)
            ml_score = ml_data.get("overall_score", 0)
            skin_type_str = ml_data.get("skin_type", "Unknown")
        except json.JSONDecodeError:
            logger.warning(
                "Failed to decode JSON for analyse_id=%s", latest_analyse.analyse_id
            )

    final_score = int((ml_score * 0.7) + (user_score * 0.3))
    await upsert_today_progress(db, user_id, final_score)

    return {
        "status": "success",
        "message": "Оценка успешно сохранена",
        "new_score": final_score,
    }
