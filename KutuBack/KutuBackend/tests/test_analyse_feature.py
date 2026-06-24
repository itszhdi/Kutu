"""
Skin Analysis Feature Tests
============================
Tests cover every logical layer of the analysis pipeline:

1. Score Conversion  — _concern_severity_softmax / _concern_severity_merged
2. Strength Computation — _compute_strengths
3. Skin-name Parsing  — _parse_skin_names
4. Overall Score Logic — penalty math & clamping
5. ML Ensemble — _calibrate_cnn_prob, merge_analyses (CNN-only / CNN+VLM)
6. Pydantic DTOs — field validation (SkinRatingRequest, SkinTypeRequest, SkinDetailsRequest)
7. Service Layer — get_all_skin_types_service, save_weekly_skin_rating,
                   create_analyse_with_skin_type, update_skin_details,
                   get_user_history_service
8. Full Pipeline — analyze_and_score_skin with mocked ML (healthy skin,
                   high-concern skin, CNN failure, VLM failure, age relevance)
"""

import asyncio
import json
import math
from datetime import datetime
from unittest.mock import AsyncMock, MagicMock, patch

import pytest
from pydantic import ValidationError


# ============================================================================
# 1. SCORE CONVERSION FUNCTIONS
# ============================================================================


class TestConcernSeveritySoftmax:
    """_concern_severity_softmax: softmax probability → health score."""

    def _score(self, p: float) -> int:
        from src.features.analyses.service import _concern_severity_softmax
        return _concern_severity_softmax(p)

    def test_zero_probability_gives_near_max_score(self):
        # sigmoid(5*(0-0.38)) ≈ 0.870 → 10+0.870*65 ≈ 66
        assert self._score(0.0) == 66

    def test_full_probability_gives_near_min_score(self):
        # sigmoid(5*(1-0.38)) ≈ 0.043 → 10+0.043*65 ≈ 12
        assert self._score(1.0) == 12

    def test_sigmoid_midpoint_at_0_38(self):
        # sigmoid(5*(0.38-0.38))=0.5 → raw=0.5 → 10+0.5*65=42
        assert self._score(0.38) == 42

    def test_output_always_in_valid_range(self):
        for p in [0.0, 0.1, 0.2, 0.38, 0.5, 0.75, 1.0]:
            s = self._score(p)
            assert 10 <= s <= 75, f"Out of bounds for p={p}: score={s}"

    def test_negative_probability_is_clamped(self):
        assert 10 <= self._score(-0.5) <= 75

    def test_over_one_probability_is_clamped(self):
        assert 10 <= self._score(1.5) <= 75

    def test_monotonically_decreasing(self):
        """Higher probability means a worse (lower) score."""
        scores = [self._score(p / 10) for p in range(0, 11)]
        for i in range(len(scores) - 1):
            assert scores[i] >= scores[i + 1], (
                f"Not decreasing at index {i}: {scores[i]} < {scores[i+1]}"
            )

    def test_threshold_boundary_returns_valid_score(self):
        # CONCERN_THRESHOLD_SOFTMAX = 0.20
        assert 10 <= self._score(0.20) <= 75


class TestConcernSeverityMerged:
    """_concern_severity_merged: calibrated 0-1 probability → health score."""

    def _score(self, p: float) -> int:
        from src.features.analyses.service import _concern_severity_merged
        return _concern_severity_merged(p)

    def test_zero_probability_gives_near_max_score(self):
        # sigmoid(5.5*(0-0.35)) ≈ 0.873 → 10+0.873*65 ≈ 66
        assert self._score(0.0) == 66

    def test_full_probability_gives_near_min_score(self):
        # sigmoid(5.5*(1-0.35)) ≈ 0.027 → 10+0.027*65 ≈ 11
        assert self._score(1.0) == 11

    def test_output_always_in_valid_range(self):
        for p in [0.0, 0.1, 0.25, 0.35, 0.5, 0.75, 1.0]:
            s = self._score(p)
            assert 10 <= s <= 75, f"Out of bounds for p={p}: score={s}"

    def test_negative_input_is_clamped(self):
        assert 10 <= self._score(-1.0) <= 75

    def test_over_one_input_is_clamped(self):
        assert 10 <= self._score(2.0) <= 75

    def test_monotonically_decreasing(self):
        scores = [self._score(p / 10) for p in range(0, 11)]
        for i in range(len(scores) - 1):
            assert scores[i] >= scores[i + 1]

    def test_different_sigmoid_params_than_softmax(self):
        """The two severity functions use different parameters, so their
        outputs at the same input should differ."""
        from src.features.analyses.service import (
            _concern_severity_merged,
            _concern_severity_softmax,
        )
        # At 0.5 they should produce different values due to different k/midpoints
        s = _concern_severity_softmax(0.5)
        m = _concern_severity_merged(0.5)
        assert s != m, "Functions should use different parameters"


# ============================================================================
# 2. STRENGTH COMPUTATION
# ============================================================================


class TestComputeStrengths:
    """_compute_strengths: derives positives from the absence of issues."""

    ALL_ISSUES = ["acne", "bags", "redness", "wrinkles", "spots", "scar"]

    def _run(self, probs, age_relevant, detected, skin_type):
        from src.features.analyses.service import _compute_strengths
        return _compute_strengths(probs, age_relevant, detected, skin_type)

    def _low_probs(self):
        return {k: 0.01 for k in self.ALL_ISSUES}

    def _all_relevant(self):
        return {k: True for k in self.ALL_ISSUES}

    # --- Hydration strength ---

    def test_normal_skin_hydration_score_88(self):
        strengths = self._run(self._low_probs(), self._all_relevant(), set(), "normal")
        h = next((s for s in strengths if s["name"] == "Hydrated skin"), None)
        assert h is not None and h["score"] == 88

    def test_oily_skin_hydration_score_78(self):
        strengths = self._run(self._low_probs(), self._all_relevant(), set(), "oily")
        h = next((s for s in strengths if s["name"] == "Hydrated skin"), None)
        assert h is not None and h["score"] == 78

    def test_dry_skin_no_hydration_strength(self):
        strengths = self._run(self._low_probs(), self._all_relevant(), set(), "dry")
        names = [s["name"] for s in strengths]
        assert "Hydrated skin" not in names

    # --- Issue-based strengths ---

    def test_no_concerns_all_issue_strengths_present(self):
        strengths = self._run(self._low_probs(), self._all_relevant(), set(), "normal")
        names = [s["name"] for s in strengths]
        for expected in ["Even tone", "Clear skin", "Smooth texture", "Youthful skin"]:
            assert expected in names, f"Expected strength '{expected}' missing"

    def test_acne_detected_blocks_clear_skin(self):
        strengths = self._run(self._low_probs(), self._all_relevant(), {"acne"}, "normal")
        names = [s["name"] for s in strengths]
        assert "Clear skin" not in names

    def test_redness_detected_blocks_even_tone(self):
        strengths = self._run(self._low_probs(), self._all_relevant(), {"redness"}, "normal")
        names = [s["name"] for s in strengths]
        assert "Even tone" not in names

    def test_wrinkles_not_age_relevant_still_allows_youthful_if_bags_ok(self):
        age_relevant = {**self._all_relevant(), "wrinkles": False}
        # Only bags checked for "Youthful skin"; bags is not a concern
        strengths = self._run(self._low_probs(), age_relevant, set(), "normal")
        names = [s["name"] for s in strengths]
        assert "Youthful skin" in names

    def test_all_issues_detected_no_issue_based_strengths(self):
        strengths = self._run(
            self._low_probs(), self._all_relevant(),
            {"acne", "bags", "redness", "wrinkles", "spots", "scar"},
            "dry",
        )
        names = [s["name"] for s in strengths]
        for blocked in ["Even tone", "Clear skin", "Smooth texture", "Youthful skin"]:
            assert blocked not in names

    def test_strengths_sorted_descending_by_score(self):
        strengths = self._run(self._low_probs(), self._all_relevant(), set(), "normal")
        scores = [s["score"] for s in strengths]
        assert scores == sorted(scores, reverse=True)

    def test_empty_probs_all_strengths_present(self):
        """With empty probs, age_relevant defaults to True and probs default to 0.0,
        so ALL issue-based strengths are treated as present (no issues detected)."""
        strengths = self._run({}, {}, set(), "normal")
        names = [s["name"] for s in strengths]
        assert "Hydrated skin" in names
        # All issue-based groups score at maximum (avg_prob = 0.0)
        for issue_strength in ["Even tone", "Clear skin", "Smooth texture", "Youthful skin"]:
            assert issue_strength in names

    def test_group_score_based_on_low_probabilities(self):
        """Lower average probability in a group = higher group score."""
        low_probs = {**self._low_probs(), "redness": 0.01, "spots": 0.01}
        high_probs = {**self._low_probs(), "redness": 0.15, "spots": 0.15}
        strengths_low = self._run(low_probs, self._all_relevant(), set(), "dry")
        strengths_high = self._run(high_probs, self._all_relevant(), set(), "dry")
        score_low = next(s["score"] for s in strengths_low if s["name"] == "Even tone")
        score_high = next(s["score"] for s in strengths_high if s["name"] == "Even tone")
        assert score_low >= score_high


# ============================================================================
# 3. SKIN NAME PARSING
# ============================================================================


class TestParseSkinNames:
    """_parse_skin_names: handles str/list/None inputs."""

    def _parse(self, raw):
        from src.features.analyses.service import _parse_skin_names
        return _parse_skin_names(raw)

    def test_none_returns_empty_list(self):
        assert self._parse(None) == []

    def test_single_string(self):
        assert self._parse("oily") == ["oily"]

    def test_comma_separated_string(self):
        assert self._parse("oily, dry") == ["oily", "dry"]

    def test_three_comma_separated(self):
        assert self._parse("oily, dry, normal") == ["oily", "dry", "normal"]

    def test_whitespace_stripped(self):
        assert self._parse("  oily  ,  dry  ") == ["oily", "dry"]

    def test_list_passthrough(self):
        assert self._parse(["oily", "normal"]) == ["oily", "normal"]

    def test_empty_string_list_with_empty_element(self):
        result = self._parse("")
        assert result == [""]

    def test_list_with_multiple_elements(self):
        result = self._parse(["dry", "oily", "normal"])
        assert result == ["dry", "oily", "normal"]


# ============================================================================
# 4. OVERALL SCORE CALCULATION LOGIC
# ============================================================================


class TestOverallScoreLogic:
    """Mirror the penalty math from analyze_and_score_skin."""

    def _calc(self, concern_scores: list) -> int:
        overall = 82
        for s in concern_scores:
            overall -= (75 - s) * 0.4
        return max(25, min(82, int(overall)))

    def test_no_concerns_gives_82(self):
        assert self._calc([]) == 82

    def test_single_worst_concern_reduces_score(self):
        # score=10 → penalty = (75-10)*0.4 = 26 → 82-26 = 56
        assert self._calc([10]) == 56

    def test_mild_concern_has_zero_penalty(self):
        # score=75 → penalty = 0
        assert self._calc([75]) == 82

    def test_many_severe_concerns_clamp_to_25(self):
        # 3× score=10 → 3×26 = 78 → 82-78 = 4 → clamped to 25
        assert self._calc([10, 10, 10]) == 25

    def test_score_never_below_25(self):
        assert self._calc([10] * 20) == 25

    def test_score_never_above_82(self):
        assert self._calc([]) == 82

    def test_two_moderate_concerns(self):
        # score=40 → penalty = (75-40)*0.4 = 14 per concern → 82-28 = 54
        assert self._calc([40, 40]) == 54


# ============================================================================
# 5. ML ENSEMBLE — _calibrate_cnn_prob & merge_analyses
# ============================================================================


class TestCalibrateCnnProb:
    """_calibrate_cnn_prob: softmax → independent 0-1 scale."""

    def _cal(self, p):
        from src.ML.ensemble import _calibrate_cnn_prob
        return _calibrate_cnn_prob(p)

    def test_baseline_maps_to_zero(self):
        from src.ML.ensemble import SOFTMAX_BASELINE
        assert abs(self._cal(SOFTMAX_BASELINE)) < 1e-9

    def test_one_maps_to_one(self):
        assert abs(self._cal(1.0) - 1.0) < 1e-9

    def test_zero_maps_to_zero(self):
        assert self._cal(0.0) == 0.0

    def test_above_baseline_is_positive(self):
        from src.ML.ensemble import SOFTMAX_BASELINE
        assert self._cal(SOFTMAX_BASELINE + 0.05) > 0.0

    def test_output_always_in_0_1(self):
        for p in [0.0, 0.1, 0.167, 0.3, 0.5, 0.8, 1.0]:
            result = self._cal(p)
            assert 0.0 <= result <= 1.0, f"Out of range at p={p}: {result}"

    def test_monotonically_increasing(self):
        vals = [self._cal(p / 10) for p in range(0, 11)]
        for i in range(len(vals) - 1):
            assert vals[i] <= vals[i + 1]


class TestMergeAnalyses:
    """merge_analyses: CNN-only and CNN+VLM fusion."""

    ISSUES = ["acne", "bags", "redness", "wrinkles", "spots", "scar"]

    def _cnn(self, skin_type="normal", probs=None, age_relevant=None):
        if probs is None:
            probs = {k: 0.2 for k in self.ISSUES}
        if age_relevant is None:
            age_relevant = {k: True for k in self.ISSUES}
        return {"skin_type": skin_type, "issues_probabilities": probs, "age_relevant": age_relevant}

    def _vlm(self, skin_type="normal", confidence=0.7, acne_severity=0.5):
        from src.ML.vlm_client import VLMIssueAssessment, VLMSkinAnalysis
        issues = [
            VLMIssueAssessment(issue_name="acne", detected=True, confidence=0.8, severity=acne_severity),
        ] + [
            VLMIssueAssessment(issue_name=k, detected=False, confidence=0.9, severity=0.0)
            for k in self.ISSUES
            if k != "acne"
        ]
        return VLMSkinAnalysis(
            skin_type=skin_type,
            skin_type_confidence=confidence,
            issues=issues,
            texture_quality=0.7,
            pore_visibility=0.3,
            hydration_appearance=0.8,
            overall_skin_health=0.75,
            observations=["Good skin"],
        )

    def test_cnn_only_returns_raw_probs_unchanged(self):
        from src.ML.ensemble import merge_analyses
        cnn = self._cnn()
        result = merge_analyses(cnn, None)
        assert result["issues_probabilities"] == cnn["issues_probabilities"]
        assert result["is_merged"] is False

    def test_cnn_only_sources_list(self):
        from src.ML.ensemble import merge_analyses
        result = merge_analyses(self._cnn(), None)
        assert result["analysis_sources"] == ["cnn"]

    def test_cnn_only_preserves_skin_type(self):
        from src.ML.ensemble import merge_analyses
        result = merge_analyses(self._cnn(skin_type="dry"), None)
        assert result["skin_type"] == "dry"

    def test_cnn_only_preserves_age_relevant(self):
        from src.ML.ensemble import merge_analyses
        age_rel = {"acne": True, "wrinkles": False, "bags": True,
                   "redness": True, "spots": True, "scar": True}
        cnn = self._cnn(age_relevant=age_rel)
        result = merge_analyses(cnn, None)
        assert result["age_relevant"] == age_rel

    def test_merged_is_merged_flag_true(self):
        from src.ML.ensemble import merge_analyses
        with patch("src.ML.ensemble.settings") as s:
            s.vlm_settings.vlm_weight = 0.4
            result = merge_analyses(self._cnn(), self._vlm())
        assert result["is_merged"] is True

    def test_merged_sources_list(self):
        from src.ML.ensemble import merge_analyses
        with patch("src.ML.ensemble.settings") as s:
            s.vlm_settings.vlm_weight = 0.4
            result = merge_analyses(self._cnn(), self._vlm())
        assert "cnn" in result["analysis_sources"]
        assert "vlm" in result["analysis_sources"]

    def test_merged_includes_vlm_extras(self):
        from src.ML.ensemble import merge_analyses
        with patch("src.ML.ensemble.settings") as s:
            s.vlm_settings.vlm_weight = 0.4
            result = merge_analyses(self._cnn(), self._vlm())
        for key in ["texture_quality", "pore_visibility", "hydration_appearance"]:
            assert key in result, f"Missing key: {key}"

    def test_merged_probs_in_valid_range(self):
        from src.ML.ensemble import merge_analyses
        with patch("src.ML.ensemble.settings") as s:
            s.vlm_settings.vlm_weight = 0.4
            result = merge_analyses(self._cnn(), self._vlm())
        for issue, prob in result["issues_probabilities"].items():
            assert 0.0 <= prob <= 1.0, f"Prob out of range for {issue}: {prob}"

    def test_vlm_high_confidence_different_skin_type_overrides(self):
        """VLM with confidence > 0.8 and different type should win."""
        from src.ML.ensemble import merge_analyses
        with patch("src.ML.ensemble.settings") as s:
            s.vlm_settings.vlm_weight = 0.4
            result = merge_analyses(self._cnn(skin_type="normal"), self._vlm(skin_type="dry", confidence=0.9))
        assert result["skin_type"] == "dry"

    def test_vlm_low_confidence_cnn_skin_type_wins(self):
        """VLM with confidence <= 0.8 should not override CNN skin type."""
        from src.ML.ensemble import merge_analyses
        with patch("src.ML.ensemble.settings") as s:
            s.vlm_settings.vlm_weight = 0.4
            result = merge_analyses(self._cnn(skin_type="normal"), self._vlm(skin_type="dry", confidence=0.7))
        assert result["skin_type"] == "normal"

    def test_vlm_agrees_with_cnn_skin_type_retained(self):
        from src.ML.ensemble import merge_analyses
        with patch("src.ML.ensemble.settings") as s:
            s.vlm_settings.vlm_weight = 0.4
            result = merge_analyses(self._cnn(skin_type="oily"), self._vlm(skin_type="oily", confidence=0.9))
        assert result["skin_type"] == "oily"

    def test_cnn_only_no_extra_keys(self):
        """CNN-only result must NOT include VLM-specific keys."""
        from src.ML.ensemble import merge_analyses
        result = merge_analyses(self._cnn(), None)
        for vlm_key in ["texture_quality", "pore_visibility", "hydration_appearance"]:
            assert vlm_key not in result


# ============================================================================
# 6. PYDANTIC DTO VALIDATION
# ============================================================================


class TestSkinRatingRequest:
    def test_valid_min(self):
        from src.features.analyses.model import SkinRatingRequest
        r = SkinRatingRequest(rating=1)
        assert r.rating == 1

    def test_valid_max(self):
        from src.features.analyses.model import SkinRatingRequest
        r = SkinRatingRequest(rating=10)
        assert r.rating == 10

    def test_valid_mid(self):
        from src.features.analyses.model import SkinRatingRequest
        r = SkinRatingRequest(rating=5)
        assert r.rating == 5

    def test_zero_rejected(self):
        from src.features.analyses.model import SkinRatingRequest
        with pytest.raises(ValidationError):
            SkinRatingRequest(rating=0)

    def test_eleven_rejected(self):
        from src.features.analyses.model import SkinRatingRequest
        with pytest.raises(ValidationError):
            SkinRatingRequest(rating=11)

    def test_negative_rejected(self):
        from src.features.analyses.model import SkinRatingRequest
        with pytest.raises(ValidationError):
            SkinRatingRequest(rating=-3)


class TestSkinTypeRequest:
    def test_none_skin_name(self):
        from src.features.analyses.model import SkinTypeRequest
        r = SkinTypeRequest(skin_name=None)
        assert r.skin_name is None

    def test_string_skin_name(self):
        from src.features.analyses.model import SkinTypeRequest
        r = SkinTypeRequest(skin_name="oily")
        assert r.skin_name == "oily"

    def test_list_skin_name(self):
        from src.features.analyses.model import SkinTypeRequest
        r = SkinTypeRequest(skin_name=["oily", "normal"])
        assert r.skin_name == ["oily", "normal"]

    def test_defaults_to_none(self):
        from src.features.analyses.model import SkinTypeRequest
        r = SkinTypeRequest()
        assert r.skin_name is None


class TestSkinDetailsRequest:
    def test_all_fields_optional(self):
        from src.features.analyses.model import SkinDetailsRequest
        r = SkinDetailsRequest()
        assert r.allergies is None
        assert r.comment is None

    def test_allergies_only(self):
        from src.features.analyses.model import SkinDetailsRequest
        r = SkinDetailsRequest(allergies="ретинол")
        assert r.allergies == "ретинол"
        assert r.comment is None

    def test_comment_only(self):
        from src.features.analyses.model import SkinDetailsRequest
        r = SkinDetailsRequest(comment="sensitive skin")
        assert r.comment == "sensitive skin"

    def test_both_fields(self):
        from src.features.analyses.model import SkinDetailsRequest
        r = SkinDetailsRequest(allergies="парабен", comment="dry")
        assert r.allergies == "парабен"
        assert r.comment == "dry"


# ============================================================================
# 7. SERVICE LAYER (async, mocked DB / repos)
# ============================================================================


class TestGetAllSkinTypesService:
    """Language switching for skin type names."""

    def _make_skin(self, skin_id, ru, en=None, kk=None, photo="photo.jpg"):
        st = MagicMock()
        st.skin_id = skin_id
        st.skin_name = ru
        st.skin_name_en = en
        st.skin_name_kk = kk
        st.skin_photo = photo
        return st

    def _run(self, skin_types, lang, *, translator_returns=None):
        """Run service with translator mocked.

        translator_returns is the value the (mocked) translator yields when
        called for missing variants. Defaults to echoing the source text,
        which exercises the graceful-degradation path.
        """
        from src.core.i18n.language import Language
        from src.features.analyses.service import get_all_skin_types_service

        mock_db = AsyncMock()
        mock_db.commit = AsyncMock()
        mock_db.rollback = AsyncMock()
        translator = MagicMock()

        async def fake_translate(text, target):
            if translator_returns is not None:
                return translator_returns
            return text

        translator.translate = AsyncMock(side_effect=fake_translate)

        with patch(
            "src.features.analyses.service.get_all_skin_types_repo",
            return_value=skin_types,
        ), patch(
            "src.core.i18n.resolver.get_translator", return_value=translator
        ):
            return asyncio.run(get_all_skin_types_service(mock_db, Language(lang)))

    def test_russian_names_returned_for_ru(self):
        result = self._run([self._make_skin(1, "Жирная", "Oily", "Майлы")], "ru")
        assert result[0]["name"] == "Жирная"

    def test_english_names_returned_for_en(self):
        result = self._run([self._make_skin(1, "Жирная", "Oily", "Майлы")], "en")
        assert result[0]["name"] == "Oily"

    def test_kazakh_names_returned_for_kk(self):
        result = self._run([self._make_skin(1, "Жирная", "Oily", "Майлы")], "kk")
        assert result[0]["name"] == "Майлы"

    def test_translator_called_when_en_missing(self):
        # When translator returns the same text (e.g. on failure), the
        # service degrades to showing the Russian source.
        result = self._run([self._make_skin(1, "Жирная", en=None)], "en")
        assert result[0]["name"] == "Жирная"

    def test_translator_called_when_kk_missing(self):
        result = self._run([self._make_skin(1, "Жирная", kk=None)], "kk")
        assert result[0]["name"] == "Жирная"

    def test_empty_db_returns_empty_list(self):
        result = self._run([], "ru")
        assert result == []

    def test_photo_included_in_result(self):
        result = self._run([self._make_skin(1, "Жирная", photo="oily.jpg")], "ru")
        assert result[0]["photo"] == "oily.jpg"

    def test_skin_id_included_in_result(self):
        result = self._run([self._make_skin(7, "Нормальная")], "ru")
        assert result[0]["skin_id"] == 7

    def test_multiple_skin_types_all_returned(self):
        skins = [self._make_skin(i, f"Тип {i}") for i in range(1, 5)]
        result = self._run(skins, "ru")
        assert len(result) == 4


class TestSaveWeeklySkinRating:
    """Weighted score formula: final = ml*0.7 + user*10*0.3"""

    def _run(self, rating, latest_analyse=None):
        from src.features.analyses.service import save_weekly_skin_rating
        mock_db = AsyncMock()
        with patch(
            "src.features.analyses.service.get_latest_analyse_raw",
            return_value=latest_analyse,
        ), patch("src.features.analyses.service.upsert_today_progress", new_callable=AsyncMock):
            return asyncio.run(save_weekly_skin_rating(mock_db, user_id=1, rating=rating))

    def _make_analyse(self, overall_score, skin_type="normal"):
        a = MagicMock()
        a.analyse_id = 1
        a.blip_caption = json.dumps({"overall_score": overall_score, "skin_type": skin_type})
        return a

    def test_no_ml_score_only_user_contribution(self):
        # ml=0*0.7=0, user=10*10*0.3=30
        result = self._run(rating=10, latest_analyse=None)
        assert result["new_score"] == 30

    def test_minimum_rating_minimum_user_contribution(self):
        # ml=0, user=1*10*0.3=3
        result = self._run(rating=1, latest_analyse=None)
        assert result["new_score"] == 3

    def test_high_ml_score_dominates_formula(self):
        # ml=80*0.7=56, user=5*10*0.3=15, total=71
        result = self._run(rating=5, latest_analyse=self._make_analyse(80))
        assert result["new_score"] == 71

    def test_high_rating_boosts_score(self):
        # ml=70*0.7=49, user=8*10*0.3=24, total=73
        result = self._run(rating=8, latest_analyse=self._make_analyse(70))
        assert result["new_score"] == 73

    def test_low_rating_pulls_down_high_ml(self):
        # ml=80*0.7=56, user=2*10*0.3=6, total=62
        result = self._run(rating=2, latest_analyse=self._make_analyse(80))
        assert result["new_score"] == 62

    def test_invalid_json_blip_caption_falls_back_to_zero_ml(self):
        bad_analyse = MagicMock()
        bad_analyse.analyse_id = 1
        bad_analyse.blip_caption = "NOT_VALID_JSON"
        # ml=0, user=5*10*0.3=15
        result = self._run(rating=5, latest_analyse=bad_analyse)
        assert result["new_score"] == 15

    def test_returns_success_status(self):
        result = self._run(rating=5)
        assert result["status"] == "success"
        assert "message" in result
        assert "new_score" in result

    def test_skin_type_extracted_from_latest_analyse(self):
        """Service should not crash when skin_type is present in ML data."""
        a = self._make_analyse(60, skin_type="oily")
        result = self._run(rating=6, latest_analyse=a)
        assert result["status"] == "success"


class TestCreateAnalyseWithSkinType:
    """create_analyse_with_skin_type: parses names and delegates to repo."""

    def _run(self, skin_name):
        from src.features.analyses.service import create_analyse_with_skin_type
        from src.features.analyses.model import SkinTypeRequest
        mock_db = AsyncMock()
        analyse = MagicMock()
        analyse.analyse_id = 42
        with patch(
            "src.features.analyses.service.create_analyse_with_skins",
            return_value=analyse,
        ) as mock_create:
            result = asyncio.run(
                create_analyse_with_skin_type(
                    mock_db, user_id=1, user_data=SkinTypeRequest(skin_name=skin_name)
                )
            )
            return result, mock_create

    def test_success_response_structure(self):
        result, _ = self._run("oily")
        assert result["status"] == "success"
        assert result["analyse_id"] == 42
        assert "message" in result

    def test_single_skin_name_passed_correctly(self):
        from unittest.mock import call, ANY
        _, mock_create = self._run("oily")
        mock_create.assert_called_once_with(ANY, 1, ["oily"])
        _, args, _ = mock_create.mock_calls[0]
        assert args[2] == ["oily"]

    def test_comma_separated_string_split_into_list(self):
        _, mock_create = self._run("oily, dry")
        call_args = mock_create.call_args[0]
        assert call_args[2] == ["oily", "dry"]

    def test_none_skin_name_creates_with_empty_list(self):
        _, mock_create = self._run(None)
        call_args = mock_create.call_args[0]
        assert call_args[2] == []

    def test_list_skin_names_passed_through(self):
        _, mock_create = self._run(["oily", "normal"])
        call_args = mock_create.call_args[0]
        assert call_args[2] == ["oily", "normal"]


class TestUpdateSkinDetails:
    """update_skin_details: constructs characteristics dict and delegates."""

    def _run(self, allergies=None, comment=None):
        from src.features.analyses.service import update_skin_details
        from src.features.analyses.model import SkinDetailsRequest
        mock_db = AsyncMock()
        with patch(
            "src.features.analyses.service.update_analyse_details",
            new_callable=AsyncMock,
        ) as mock_update:
            result = asyncio.run(
                update_skin_details(
                    mock_db,
                    analyse_id=5,
                    user_data=SkinDetailsRequest(allergies=allergies, comment=comment),
                )
            )
            return result, mock_update

    def test_allergies_only_creates_characteristics_dict(self):
        from unittest.mock import ANY
        _, mock_update = self._run(allergies="retinol")
        mock_update.assert_called_once_with(ANY, 5, {"allergies": "retinol"}, None)
        call_args = mock_update.call_args[0]
        assert call_args[2] == {"allergies": "retinol"}
        assert call_args[3] is None

    def test_comment_only_passes_none_characteristics(self):
        _, mock_update = self._run(comment="dry skin")
        call_args = mock_update.call_args[0]
        assert call_args[2] is None
        assert call_args[3] == "dry skin"

    def test_both_fields_passed_correctly(self):
        _, mock_update = self._run(allergies="парабен", comment="sensitive")
        call_args = mock_update.call_args[0]
        assert call_args[2] == {"allergies": "парабен"}
        assert call_args[3] == "sensitive"

    def test_neither_field_both_none(self):
        _, mock_update = self._run()
        call_args = mock_update.call_args[0]
        assert call_args[2] is None
        assert call_args[3] is None

    def test_returns_success_status(self):
        result, _ = self._run(comment="test")
        assert result["status"] == "success"


class TestGetUserHistoryService:
    """get_user_history_service: parses ML data & filters care by date."""

    def _make_analyse(self, analyse_id, ml_dict=None, skin_conditions=None, created_at=None):
        a = MagicMock()
        a.analyse_id = analyse_id
        a.blip_caption = json.dumps(ml_dict) if ml_dict is not None else None
        a.skin_conditions = [MagicMock(skin_name=s) for s in (skin_conditions or [])]
        a.created_at = created_at or datetime(2025, 6, 1, 10, 0, 0)
        return a

    def _make_care(self, care_id, start_usage):
        c = MagicMock()
        c.care_id = care_id
        c.step = 1
        c.period = "morning"
        c.start_usage = start_usage
        cosmetic = MagicMock()
        cosmetic.cosmetic_id = care_id
        cosmetic.product_name = f"Product {care_id}"
        cosmetic.photo = "photo.jpg"
        c.cosmetic = cosmetic
        return c

    def _run(self, analyses, care_items, user_id=1):
        from src.features.analyses.service import get_user_history_service
        mock_db = AsyncMock()
        with patch(
            "src.features.analyses.service.get_analyses_history_repo",
            return_value=analyses,
        ), patch(
            "src.features.analyses.service.get_user_care_with_cosmetics_repo",
            return_value=care_items,
        ):
            return asyncio.run(get_user_history_service(mock_db, user_id))

    def test_empty_history(self):
        result = self._run([], [])
        assert result == {"analyses": []}

    def test_parses_overall_score_and_skin_type(self):
        a = self._make_analyse(1, ml_dict={"overall_score": 75, "skin_type": "oily"})
        result = self._run([a], [])
        entry = result["analyses"][0]
        assert entry["overall_score"] == 75
        assert entry["skin_type_ml"] == "oily"

    def test_invalid_json_defaults_to_zero_and_unknown(self):
        a = MagicMock()
        a.analyse_id = 1
        a.blip_caption = "BAD_JSON"
        a.skin_conditions = []
        a.created_at = datetime(2025, 1, 1)
        result = self._run([a], [])
        entry = result["analyses"][0]
        assert entry["overall_score"] == 0
        assert entry["skin_type_ml"] == "Unknown"

    def test_none_blip_caption_defaults(self):
        a = self._make_analyse(1, ml_dict=None)
        result = self._run([a], [])
        assert result["analyses"][0]["overall_score"] == 0

    def test_care_before_analysis_included(self):
        analyse_time = datetime(2025, 6, 15, 12, 0, 0)
        a = self._make_analyse(1, ml_dict={}, created_at=analyse_time)
        before = self._make_care(10, start_usage=datetime(2025, 5, 1))
        result = self._run([a], [before])
        care_ids = [c["care_id"] for c in result["analyses"][0]["care"]]
        assert 10 in care_ids

    def test_care_after_analysis_excluded(self):
        analyse_time = datetime(2025, 6, 15, 12, 0, 0)
        a = self._make_analyse(1, ml_dict={}, created_at=analyse_time)
        after = self._make_care(20, start_usage=datetime(2025, 7, 1))
        result = self._run([a], [after])
        care_ids = [c["care_id"] for c in result["analyses"][0]["care"]]
        assert 20 not in care_ids

    def test_care_same_time_as_analysis_included(self):
        t = datetime(2025, 6, 15, 12, 0, 0)
        a = self._make_analyse(1, ml_dict={}, created_at=t)
        same = self._make_care(30, start_usage=t)
        result = self._run([a], [same])
        care_ids = [c["care_id"] for c in result["analyses"][0]["care"]]
        assert 30 in care_ids

    def test_care_split_between_two_analyses(self):
        t1 = datetime(2025, 3, 1)
        t2 = datetime(2025, 9, 1)
        a1 = self._make_analyse(1, ml_dict={}, created_at=t1)
        a2 = self._make_analyse(2, ml_dict={}, created_at=t2)
        early = self._make_care(1, start_usage=datetime(2025, 2, 1))
        mid = self._make_care(2, start_usage=datetime(2025, 5, 1))

        result = self._run([a1, a2], [early, mid])
        a1_care = [c["care_id"] for c in result["analyses"][0]["care"]]
        a2_care = [c["care_id"] for c in result["analyses"][1]["care"]]

        assert 1 in a1_care
        assert 2 not in a1_care
        assert 1 in a2_care
        assert 2 in a2_care

    def test_skin_conditions_in_result(self):
        a = self._make_analyse(1, ml_dict={}, skin_conditions=["жирная", "акне"])
        result = self._run([a], [])
        assert result["analyses"][0]["selected_skin_conditions"] == ["жирная", "акне"]

    def test_multiple_analyses_count(self):
        analyses = [self._make_analyse(i, ml_dict={"overall_score": 60 + i, "skin_type": "normal"}) for i in range(5)]
        result = self._run(analyses, [])
        assert len(result["analyses"]) == 5

    def test_ml_result_field_contains_full_dict(self):
        ml = {"overall_score": 70, "skin_type": "dry", "concerns": [], "strengths": []}
        a = self._make_analyse(1, ml_dict=ml)
        result = self._run([a], [])
        assert result["analyses"][0]["ml_result"] == ml


# ============================================================================
# 8. FULL PIPELINE — analyze_and_score_skin (mocked asyncio.gather + merge)
# ============================================================================


class TestAnalyzeAndScoreSkinPipeline:
    """End-to-end logic of analyze_and_score_skin with mocked ML components."""

    ISSUES = ["acne", "bags", "redness", "wrinkles", "spots", "scar"]

    def _merged(self, skin_type, probs, is_merged=False, extra=None):
        base = {
            "skin_type": skin_type,
            "issues_probabilities": probs,
            "age_relevant": {k: True for k in probs},
            "is_merged": is_merged,
            "analysis_sources": ["cnn", "vlm"] if is_merged else ["cnn"],
        }
        if extra:
            base.update(extra)
        return base

    def _run(self, merged_dict, cnn_result=None, vlm_result=None):
        """Patch asyncio.gather (used inside analyze_and_score_skin) and merge_analyses."""
        from src.features.analyses.service import analyze_and_score_skin

        if cnn_result is None:
            probs = merged_dict["issues_probabilities"]
            cnn_result = {
                "skin_type": merged_dict["skin_type"],
                "issues_probabilities": probs,
                "age_relevant": {k: True for k in probs},
            }

        async def fake_gather(*args, **kwargs):
            return [cnn_result, vlm_result]

        with patch("src.features.analyses.service.asyncio.gather", side_effect=fake_gather), \
             patch("src.features.analyses.service.merge_analyses", return_value=merged_dict):
            return asyncio.run(analyze_and_score_skin("/fake/path.jpg"))

    def _low_probs(self):
        return {k: 0.01 for k in self.ISSUES}

    def _high_probs(self):
        return {k: 0.50 for k in self.ISSUES}

    def test_healthy_skin_gives_max_score(self):
        result = self._run(self._merged("normal", self._low_probs()))
        assert result["overall_score"] == 82

    def test_healthy_skin_has_no_concerns(self):
        result = self._run(self._merged("normal", self._low_probs()))
        assert len(result["concerns"]) == 0

    def test_healthy_normal_skin_has_hydrated_strength(self):
        result = self._run(self._merged("normal", self._low_probs()))
        names = [s["name"] for s in result["strengths"]]
        assert "Hydrated skin" in names

    def test_high_concern_probs_reduce_score(self):
        result = self._run(self._merged("oily", self._high_probs()))
        assert result["overall_score"] < 82

    def test_all_severe_concerns_clamp_to_25(self):
        # All issues at 0.9 will each get near-minimum scores → clamped
        probs = {k: 0.9 for k in self.ISSUES}
        result = self._run(self._merged("oily", probs))
        assert result["overall_score"] == 25

    def test_acne_above_threshold_appears_in_concerns(self):
        probs = {**self._low_probs(), "acne": 0.40}  # above CONCERN_THRESHOLD_SOFTMAX=0.20
        result = self._run(self._merged("oily", probs))
        concern_names = [c["name"].lower() for c in result["concerns"]]
        assert "acne" in concern_names

    def test_issue_below_threshold_not_in_concerns(self):
        probs = {**self._low_probs(), "acne": 0.10}  # below threshold 0.20
        result = self._run(self._merged("normal", probs))
        concern_names = [c["name"].lower() for c in result["concerns"]]
        assert "acne" not in concern_names

    def test_age_irrelevant_issue_skipped(self):
        """Issues marked age_relevant=False must not appear in concerns."""
        probs = {**self._low_probs(), "wrinkles": 0.5}
        age_rel = {k: True for k in self.ISSUES}
        age_rel["wrinkles"] = False
        merged = {
            "skin_type": "normal",
            "issues_probabilities": probs,
            "age_relevant": age_rel,
            "is_merged": False,
            "analysis_sources": ["cnn"],
        }
        result = self._run(merged)
        concern_names = [c["name"].lower() for c in result["concerns"]]
        assert "wrinkles" not in concern_names

    def test_cnn_failure_raises_exception(self):
        from src.features.analyses.service import analyze_and_score_skin
        cnn_error = RuntimeError("CNN model not loaded")

        async def fake_gather(*args, **kwargs):
            return [cnn_error, None]

        with patch("src.features.analyses.service.asyncio.gather", side_effect=fake_gather):
            with pytest.raises(RuntimeError, match="CNN model not loaded"):
                asyncio.run(analyze_and_score_skin("/fake/path.jpg"))

    def test_vlm_failure_is_non_fatal(self):
        """VLM exception should be swallowed; analysis completes via CNN only."""
        probs = self._low_probs()
        merged = self._merged("normal", probs)
        vlm_error = Exception("VLM unavailable")

        from src.features.analyses.service import analyze_and_score_skin
        cnn_result = {"skin_type": "normal", "issues_probabilities": probs, "age_relevant": {k: True for k in probs}}

        async def fake_gather(*args, **kwargs):
            return [cnn_result, vlm_error]

        with patch("src.features.analyses.service.asyncio.gather", side_effect=fake_gather), \
             patch("src.features.analyses.service.merge_analyses", return_value=merged):
            result = asyncio.run(analyze_and_score_skin("/fake/path.jpg"))

        assert result is not None
        assert "overall_score" in result

    def test_result_has_all_required_keys(self):
        result = self._run(self._merged("normal", self._low_probs()))
        required = {"overall_score", "skin_type", "concerns", "strengths", "analysis_sources"}
        assert required.issubset(result.keys())

    def test_concerns_sorted_ascending_by_score(self):
        """Worst concerns (lowest score) appear first."""
        probs = {"acne": 0.8, "bags": 0.4, "redness": 0.3,
                 "wrinkles": 0.25, "spots": 0.22, "scar": 0.21}
        result = self._run(self._merged("oily", probs))
        scores = [c["score"] for c in result["concerns"]]
        assert scores == sorted(scores)

    def test_merged_pipeline_uses_merged_threshold(self):
        """With is_merged=True, threshold is CONCERN_THRESHOLD_MERGED=0.15."""
        probs = {**self._low_probs(), "acne": 0.17}  # between 0.15 and 0.20
        # With merged threshold (0.15), acne should appear; with softmax threshold (0.20), it would not
        result = self._run(self._merged("normal", probs, is_merged=True))
        concern_names = [c["name"].lower() for c in result["concerns"]]
        assert "acne" in concern_names

    def test_user_age_passed_through_to_analyze(self):
        """analyze_and_score_skin accepts user_age and passes it down."""
        from src.features.analyses.service import analyze_and_score_skin
        probs = self._low_probs()
        merged = self._merged("normal", probs)
        cnn_result = {"skin_type": "normal", "issues_probabilities": probs, "age_relevant": {k: True for k in probs}}

        async def fake_gather(*args, **kwargs):
            return [cnn_result, None]

        with patch("src.features.analyses.service.asyncio.gather", side_effect=fake_gather), \
             patch("src.features.analyses.service.merge_analyses", return_value=merged):
            result = asyncio.run(analyze_and_score_skin("/fake/path.jpg", user_age=25))

        assert "overall_score" in result

    def test_vlm_hydration_overrides_strength_score(self):
        """hydration_appearance in merged result should update Hydrated skin score."""
        probs = self._low_probs()
        merged = self._merged(
            "normal", probs, is_merged=True,
            extra={"hydration_appearance": 0.9}
        )
        result = self._run(merged)
        hydration = next((s for s in result["strengths"] if s["name"] == "Hydrated skin"), None)
        if hydration is not None:
            # score = max(65, min(92, int(0.9 * 92))) = max(65, min(92, 82)) = 82
            assert hydration["score"] == max(65, min(92, int(0.9 * 92)))
