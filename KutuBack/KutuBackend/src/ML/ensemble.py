from src.ML.vlm_client import VLMSkinAnalysis
from src.ML.config import SKIN_ISSUE_CLASSES
from src.core.config import settings

NUM_ISSUE_CLASSES = len(SKIN_ISSUE_CLASSES)  # 6
SOFTMAX_BASELINE = 1.0 / NUM_ISSUE_CLASSES   # ~0.167


def _calibrate_cnn_prob(softmax_prob: float) -> float:
    """
    Transform CNN softmax probability to an independent 0-1 severity scale.
    Softmax baseline (uniform = 1/6 ≈ 0.167) maps to 0.0.
    Softmax 1.0 maps to 1.0.
    """
    calibrated = max(0.0, (softmax_prob - SOFTMAX_BASELINE) / (1.0 - SOFTMAX_BASELINE))
    return min(1.0, calibrated)


def merge_analyses(
    cnn_result: dict,
    vlm_result: VLMSkinAnalysis | None,
) -> dict:
    """
    Merge CNN and VLM analysis results using calibrated weighted fusion.
    If vlm_result is None, returns CNN raw softmax probs (for the service
    to apply the softmax-appropriate threshold).
    """
    cnn_probs = cnn_result["issues_probabilities"]
    age_relevant = cnn_result.get("age_relevant", {})
    skin_type = cnn_result["skin_type"]

    # CNN-only fallback: return raw softmax probs, no calibration needed
    if vlm_result is None:
        return {
            "skin_type": skin_type,
            "issues_probabilities": dict(cnn_probs),
            "age_relevant": age_relevant,
            "analysis_sources": ["cnn"],
            "is_merged": False,
        }

    # VLM available: calibrate CNN softmax → independent scale, then merge
    vlm_weight = settings.vlm_settings.vlm_weight
    cnn_weight = 1.0 - vlm_weight

    vlm_severities = {}
    for issue in vlm_result.issues:
        vlm_severities[issue.issue_name.lower()] = issue.severity if issue.detected else 0.0

    merged_probs = {}
    for issue_name, cnn_prob in cnn_probs.items():
        cnn_calibrated = _calibrate_cnn_prob(cnn_prob)
        vlm_sev = vlm_severities.get(issue_name.lower(), 0.0)
        merged = cnn_weight * cnn_calibrated + vlm_weight * vlm_sev
        merged_probs[issue_name] = round(max(0.0, min(1.0, merged)), 4)

    # Skin type: if both agree, use it; if VLM is very confident, prefer VLM
    vlm_type = vlm_result.skin_type.lower().strip()
    if vlm_type in ("dry", "normal", "oily") and vlm_type != skin_type:
        if vlm_result.skin_type_confidence > 0.8:
            skin_type = vlm_type

    vlm_extras = {
        "texture_quality": round(vlm_result.texture_quality, 2),
        "pore_visibility": round(vlm_result.pore_visibility, 2),
        "hydration_appearance": round(vlm_result.hydration_appearance, 2),
        "vlm_skin_health": round(vlm_result.overall_skin_health, 2),
        "vlm_observations": vlm_result.observations,
    }

    return {
        "skin_type": skin_type,
        "issues_probabilities": merged_probs,
        "age_relevant": age_relevant,
        "analysis_sources": ["cnn", "vlm"],
        "is_merged": True,
        **vlm_extras,
    }
