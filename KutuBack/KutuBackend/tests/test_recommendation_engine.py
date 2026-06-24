"""
Recommendation Engine Accuracy Tests

Tests the recommendation engine against a comprehensive set of user profiles
and cosmetic products, measuring accuracy across multiple dimensions:
- Allergy filtering (must be 100%)
- Skin type matching
- Concern-ingredient matching
- Age filtering
- Chemical conflict prevention
- VLM data integration (hydration, texture, pores)
- User comment processing
- Overall recommendation accuracy (target: >90%)
"""
import json
import pytest
from datetime import date
from unittest.mock import MagicMock, PropertyMock
from typing import List

from src.features.recommendations.engine import (
    RecommendationEngine,
    CONCERN_INGREDIENTS,
    CONFLICTING_ACTIVES,
    CATEGORIES_STEPS,
    COMMON_ALLERGENS,
    HYDRATION_INGREDIENTS,
    SIGNAL_INGREDIENTS,
    VLM_OBSERVATION_SIGNALS,
)


# ---------------------------------------------------------------------------
# Helpers to create mock entities
# ---------------------------------------------------------------------------

def _mock_user(age: int = 25, sex: str = "female") -> MagicMock:
    user = MagicMock()
    type(user).age = PropertyMock(return_value=age)
    user.sex = sex
    user.birth_date = date(date.today().year - age, 1, 1)
    return user


def _mock_skin_type(name: str) -> MagicMock:
    st = MagicMock()
    st.skin_name = name
    return st


def _mock_cosmetic(
    cosmetic_id: int,
    product_name: str = "Test Product",
    composition: str = "aqua, glycerin",
    description: str = "moisturizer",
    purpose: str = "hydration",
    price: int = 1000,
    age: int = 0,
    category_id: int = 3,
    skin_types: List[str] = None,
) -> MagicMock:
    product = MagicMock()
    product.cosmetic_id = cosmetic_id
    product.product_name = product_name
    product.composition = composition
    product.description = description
    product.purpose = purpose
    product.price = price
    product.volume = 50
    product.age = age
    product.category_id = category_id
    product.skin_types = [_mock_skin_type(st) for st in (skin_types or ["normal"])]
    return product


def _mock_analyse(
    blip_caption: dict = None,
    skin_conditions: List[str] = None,
    user_comment: str = None,
    characteristics: dict = None,
) -> MagicMock:
    analyse = MagicMock()
    analyse.blip_caption = json.dumps(blip_caption) if blip_caption else None
    analyse.skin_conditions = (
        [_mock_skin_type(s) for s in skin_conditions] if skin_conditions else []
    )
    analyse.user_comment = user_comment
    analyse.characteristics = characteristics
    return analyse


# ---------------------------------------------------------------------------
# 1. ALLERGY FILTERING TESTS — must be 100% accurate
# ---------------------------------------------------------------------------

class TestAllergyFiltering:
    """Allergy filtering must reject every product containing an allergen."""

    def test_allergy_from_characteristics_blocks_product(self):
        """Allergies stored in characteristics JSONB are respected."""
        user = _mock_user()
        analyse = _mock_analyse(
            characteristics={"allergies": "ретинол, парабен"},
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        product_with_retinol = _mock_cosmetic(
            1, composition="aqua, retinol, glycerin"
        )
        product_safe = _mock_cosmetic(
            2, composition="aqua, glycerin, niacinamide"
        )
        engine = RecommendationEngine(user, analyse, [product_with_retinol, product_safe])
        ids = engine.generate_routine()
        assert 1 not in ids, "Product with retinol must be excluded (allergy)"
        assert 2 in ids, "Safe product should be recommended"

    def test_allergy_paraben_expansion(self):
        """Allergen 'парабен' expands to INCI paraben variants."""
        user = _mock_user()
        analyse = _mock_analyse(
            characteristics={"allergies": "парабен"},
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        product = _mock_cosmetic(
            1, composition="aqua, methylparaben, glycerin"
        )
        engine = RecommendationEngine(user, analyse, [product])
        ids = engine.generate_routine()
        assert 1 not in ids, "Methylparaben should be caught via парабен expansion"

    def test_allergy_from_comment_fallback(self):
        """Allergies from user_comment (legacy) still work."""
        user = _mock_user()
        analyse = _mock_analyse(
            user_comment="У меня аллергия на ланолин и отдушки",
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        product_lanolin = _mock_cosmetic(
            1, composition="aqua, lanolin, glycerin", skin_types=["normal"]
        )
        product_fragrance = _mock_cosmetic(
            2, composition="aqua, parfum, glycerin", skin_types=["normal"]
        )
        product_safe = _mock_cosmetic(
            3, composition="aqua, glycerin, niacinamide", skin_types=["normal"]
        )
        engine = RecommendationEngine(user, analyse, [product_lanolin, product_fragrance, product_safe])
        ids = engine.generate_routine()
        assert 1 not in ids, "Lanolin product must be excluded"
        assert 2 not in ids, "Fragrance/parfum product must be excluded"
        assert 3 in ids

    def test_allergy_multiple_comma_separated(self):
        """Multiple allergies separated by commas are all respected."""
        user = _mock_user()
        analyse = _mock_analyse(
            characteristics={"allergies": "salicylic acid, retinol, fragrance"},
            blip_caption={"skin_type": "oily", "concerns": []},
        )
        products = [
            _mock_cosmetic(1, composition="aqua, salicylic acid", skin_types=["oily"]),
            _mock_cosmetic(2, composition="aqua, retinol", skin_types=["oily"]),
            _mock_cosmetic(3, composition="aqua, fragrance", skin_types=["oily"]),
            _mock_cosmetic(4, composition="aqua, glycerin, niacinamide", skin_types=["oily"]),
        ]
        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()
        assert ids == [4], "Only allergen-free product should remain"

    def test_allergy_accuracy_rate(self):
        """Verify 100% allergy filtering across a batch of products."""
        user = _mock_user()
        allergen = "niacinamide"
        analyse = _mock_analyse(
            characteristics={"allergies": allergen},
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        products = []
        allergen_product_ids = set()
        for i in range(1, 51):
            if i % 3 == 0:
                comp = f"aqua, {allergen}, glycerin"
                allergen_product_ids.add(i)
            else:
                comp = "aqua, glycerin, panthenol"
            products.append(_mock_cosmetic(i, composition=comp))

        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()
        leaked = allergen_product_ids.intersection(ids)
        assert len(leaked) == 0, f"Allergen products leaked: {leaked}"
        print(f"Allergy filtering: 100% accurate ({len(allergen_product_ids)} allergen products blocked)")


# ---------------------------------------------------------------------------
# 2. SKIN TYPE MATCHING TESTS
# ---------------------------------------------------------------------------

class TestSkinTypeMatching:
    def test_matching_skin_type_scores_higher(self):
        """Products matching user's skin type should score higher."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={"skin_type": "dry", "concerns": []},
        )
        product_match = _mock_cosmetic(1, skin_types=["dry"], composition="aqua, glycerin")
        product_mismatch = _mock_cosmetic(2, skin_types=["oily"], composition="aqua, glycerin")
        engine = RecommendationEngine(user, analyse, [product_mismatch, product_match])
        score_match = engine._calculate_score(product_match)
        score_mismatch = engine._calculate_score(product_mismatch)
        assert score_match > score_mismatch, "Matching skin type must score higher"

    def test_ml_skin_type_fallback(self):
        """When no skin_conditions selected, ML skin type is used."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=[],
            blip_caption={"skin_type": "oily", "concerns": []},
        )
        product = _mock_cosmetic(1, skin_types=["oily"])
        engine = RecommendationEngine(user, analyse, [product])
        assert "oily" in engine.user_profile["skin_types"]

    def test_skin_type_accuracy_batch(self):
        """Measure skin type matching accuracy over a product batch."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={"skin_type": "dry", "concerns": []},
        )
        products = []
        matching_ids = set()
        non_matching_ids = set()
        for i in range(1, 31):
            if i % 2 == 0:
                products.append(_mock_cosmetic(i, skin_types=["dry"], composition="aqua, glycerin"))
                matching_ids.add(i)
            else:
                products.append(_mock_cosmetic(i, skin_types=["oily"], composition="aqua, glycerin"))
                non_matching_ids.add(i)

        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()

        # All recommended products should prefer matching skin type
        recommended_matching = len(set(ids) & matching_ids)
        recommended_non = len(set(ids) & non_matching_ids)
        accuracy = recommended_matching / len(ids) if ids else 0
        print(f"Skin type match accuracy: {accuracy:.0%} ({recommended_matching}/{len(ids)} match)")
        assert accuracy >= 0.9, f"Skin type accuracy {accuracy:.0%} is below 90%"


# ---------------------------------------------------------------------------
# 3. CONCERN-INGREDIENT MATCHING TESTS
# ---------------------------------------------------------------------------

class TestConcernMatching:
    def test_acne_concern_prefers_salicylic_acid(self):
        """Acne concern boosts products with salicylic acid."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [{"name": "Acne", "score": 65}],
            },
        )
        product_target = _mock_cosmetic(
            1, composition="aqua, salicylic acid, niacinamide",
            skin_types=["oily"],
        )
        product_generic = _mock_cosmetic(
            2, composition="aqua, glycerin, panthenol",
            skin_types=["oily"],
        )
        engine = RecommendationEngine(user, analyse, [product_generic, product_target])
        score_target = engine._calculate_score(product_target)
        score_generic = engine._calculate_score(product_generic)
        assert score_target > score_generic, "Acne-targeting product must score higher"

    def test_severity_weighting(self):
        """Higher severity concerns should have more scoring weight."""
        user = _mock_user()
        analyse_severe = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [{"name": "Acne", "score": 70}],
            },
        )
        analyse_mild = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [{"name": "Acne", "score": 20}],
            },
        )
        product = _mock_cosmetic(
            1, composition="aqua, salicylic acid", skin_types=["oily"]
        )

        engine_severe = RecommendationEngine(user, analyse_severe, [product])
        engine_mild = RecommendationEngine(user, analyse_mild, [product])
        score_severe = engine_severe._calculate_score(product)
        score_mild = engine_mild._calculate_score(product)
        assert score_severe > score_mild, "Severe concern must produce higher score"

    def test_all_concern_types_have_ingredients(self):
        """Every concern type in CONCERN_INGREDIENTS is handled correctly."""
        user = _mock_user()
        for concern_name, ingredients in CONCERN_INGREDIENTS.items():
            analyse = _mock_analyse(
                skin_conditions=["normal"],
                blip_caption={
                    "skin_type": "normal",
                    "concerns": [{"name": concern_name, "score": 60}],
                },
            )
            product = _mock_cosmetic(
                1,
                composition=f"aqua, {ingredients[0]}, glycerin",
                skin_types=["normal"],
            )
            engine = RecommendationEngine(user, analyse, [product])
            score = engine._calculate_score(product)
            assert score > 20.0, f"Concern '{concern_name}' with ingredient '{ingredients[0]}' should score >20, got {score}"

    def test_concern_match_accuracy_batch(self):
        """Measure accuracy: products with concern-relevant ingredients rank higher."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [
                    {"name": "Acne", "score": 65},
                    {"name": "Redness", "score": 55},
                ],
            },
        )

        # Create 20 targeted products and 20 irrelevant
        products = []
        targeted_ids = set()
        for i in range(1, 21):
            ing = CONCERN_INGREDIENTS["Acne"][i % len(CONCERN_INGREDIENTS["Acne"])]
            products.append(_mock_cosmetic(
                i, composition=f"aqua, {ing}, glycerin",
                skin_types=["normal"], category_id=(i % 7) + 1,
            ))
            targeted_ids.add(i)
        for i in range(21, 41):
            products.append(_mock_cosmetic(
                i, composition="aqua, glycerin, tocopherol",
                skin_types=["normal"], category_id=(i % 7) + 1,
            ))

        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()
        targeted_in_recs = len(set(ids) & targeted_ids)
        accuracy = targeted_in_recs / len(ids) if ids else 0
        print(f"Concern-ingredient accuracy: {accuracy:.0%} ({targeted_in_recs}/{len(ids)})")
        assert accuracy >= 0.9, f"Concern match accuracy {accuracy:.0%} below 90%"


# ---------------------------------------------------------------------------
# 4. AGE FILTERING TESTS
# ---------------------------------------------------------------------------

class TestAgeFiltering:
    def test_underage_products_excluded(self):
        """Products for older users must be excluded."""
        user = _mock_user(age=16)
        analyse = _mock_analyse(
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        product_adult = _mock_cosmetic(1, age=18)
        product_any = _mock_cosmetic(2, age=0)
        engine = RecommendationEngine(user, analyse, [product_adult, product_any])
        ids = engine.generate_routine()
        assert 1 not in ids, "Product for 18+ must be excluded for 16 year old"
        assert 2 in ids

    def test_age_match_bonus(self):
        """Products with appropriate age get a score bonus."""
        user = _mock_user(age=30)
        analyse = _mock_analyse(
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        product_age = _mock_cosmetic(1, age=25, skin_types=["normal"])
        product_no_age = _mock_cosmetic(2, age=0, skin_types=["normal"])
        engine = RecommendationEngine(user, analyse, [product_age, product_no_age])
        score_age = engine._calculate_score(product_age)
        score_no_age = engine._calculate_score(product_no_age)
        assert score_age > score_no_age, "Age-matched product should score higher"


# ---------------------------------------------------------------------------
# 5. CHEMICAL CONFLICT TESTS
# ---------------------------------------------------------------------------

class TestChemicalConflicts:
    def test_retinol_and_aha_not_together(self):
        """Retinol and AHA/BHA should not coexist in a routine."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [{"name": "Wrinkles", "score": 65}, {"name": "Acne", "score": 65}],
            },
        )
        product_retinol = _mock_cosmetic(
            1, composition="aqua, retinol, glycerin",
            skin_types=["normal"], category_id=4,
        )
        product_aha = _mock_cosmetic(
            2, composition="aqua, glycolic acid, glycerin",
            skin_types=["normal"], category_id=8,
        )
        engine = RecommendationEngine(user, analyse, [product_retinol, product_aha])
        ids = engine.generate_routine()
        has_both = 1 in ids and 2 in ids
        assert not has_both, "Retinol + AHA must not coexist in routine"

    def test_vitamin_c_and_retinol_not_together(self):
        """Vitamin C and Retinol should not coexist."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        product_vc = _mock_cosmetic(
            1, composition="aqua, ascorbic acid", skin_types=["normal"], category_id=3,
        )
        product_ret = _mock_cosmetic(
            2, composition="aqua, retinol", skin_types=["normal"], category_id=4,
        )
        engine = RecommendationEngine(user, analyse, [product_vc, product_ret])
        ids = engine.generate_routine()
        assert not (1 in ids and 2 in ids), "Vitamin C + Retinol must not coexist"

    def test_conflict_accuracy_rate(self):
        """No conflicting actives should ever appear together in a routine."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [
                    {"name": "Wrinkles", "score": 60},
                    {"name": "Acne", "score": 60},
                    {"name": "Spots", "score": 60},
                ],
            },
        )
        products = [
            _mock_cosmetic(1, composition="aqua, retinol", skin_types=["normal"], category_id=4),
            _mock_cosmetic(2, composition="aqua, glycolic acid", skin_types=["normal"], category_id=8),
            _mock_cosmetic(3, composition="aqua, ascorbic acid", skin_types=["normal"], category_id=3),
            _mock_cosmetic(4, composition="aqua, peptide complex", skin_types=["normal"], category_id=2),
            _mock_cosmetic(5, composition="aqua, salicylic acid", skin_types=["normal"], category_id=1),
            _mock_cosmetic(6, composition="aqua, glycerin", skin_types=["normal"], category_id=5),
        ]
        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()

        # Verify no conflicts
        selected_actives = set()
        for pid in ids:
            prod = next(p for p in products if p.cosmetic_id == pid)
            actives = engine._get_product_actives(prod.composition)
            for a in actives:
                conflicts = CONFLICTING_ACTIVES.get(a, [])
                for c in conflicts:
                    assert c not in selected_actives, (
                        f"Conflict: {a} conflicts with {c} in routine"
                    )
            selected_actives.update(actives)
        print(f"Chemical conflict check: 100% safe (no conflicts in {len(ids)} products)")


# ---------------------------------------------------------------------------
# 6. VLM DATA INTEGRATION TESTS
# ---------------------------------------------------------------------------

class TestVLMIntegration:
    def test_low_hydration_boosts_hydrating_products(self):
        """Low hydration score boosts products with hydrating ingredients."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={
                "skin_type": "dry",
                "concerns": [],
                "hydration_appearance": 0.2,  # Very dehydrated
            },
        )
        product_hydrating = _mock_cosmetic(
            1, composition="aqua, hyaluronic acid, glycerin, squalane",
            skin_types=["dry"],
        )
        product_plain = _mock_cosmetic(
            2, composition="aqua, tocopherol",
            skin_types=["dry"],
        )
        engine = RecommendationEngine(user, analyse, [product_plain, product_hydrating])
        score_h = engine._calculate_score(product_hydrating)
        score_p = engine._calculate_score(product_plain)
        assert score_h > score_p, "Hydrating product must score higher for dehydrated skin"

    def test_high_hydration_no_bonus(self):
        """Good hydration should not give extra hydration bonus."""
        user = _mock_user()
        analyse_good = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [],
                "hydration_appearance": 0.9,
            },
        )
        analyse_bad = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [],
                "hydration_appearance": 0.2,
            },
        )
        product = _mock_cosmetic(
            1, composition="aqua, hyaluronic acid", skin_types=["normal"]
        )
        engine_good = RecommendationEngine(user, analyse_good, [product])
        engine_bad = RecommendationEngine(user, analyse_bad, [product])
        score_good = engine_good._calculate_score(product)
        score_bad = engine_bad._calculate_score(product)
        assert score_bad > score_good, "Dehydrated user should get higher score for hydrating product"

    def test_poor_texture_boosts_exfoliants(self):
        """Poor texture quality boosts products with exfoliating ingredients."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [],
                "texture_quality": 0.2,
            },
        )
        product = _mock_cosmetic(
            1, composition="aqua, glycolic acid", skin_types=["normal"]
        )
        engine = RecommendationEngine(user, analyse, [product])
        score = engine._calculate_score(product)
        assert score > 20.0, "Poor texture should boost exfoliant score beyond skin match"

    def test_visible_pores_boosts_pore_products(self):
        """High pore visibility boosts pore-minimizing products."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [],
                "pore_visibility": 0.8,
            },
        )
        product = _mock_cosmetic(
            1, composition="aqua, niacinamide, zinc pca", skin_types=["oily"]
        )
        engine = RecommendationEngine(user, analyse, [product])
        score = engine._calculate_score(product)
        assert score > 20.0, "Pore-minimizing product should get extra points"


# ---------------------------------------------------------------------------
# 7. USER COMMENT PROCESSING TESTS
# ---------------------------------------------------------------------------

class TestUserCommentProcessing:
    def test_comment_keywords_boost_score(self):
        """Relevant keywords in user comment boost matching products."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["normal"],
            user_comment="Беспокоит сухость и шелушение",
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        product_matching = _mock_cosmetic(
            1, description="крем от сухость и шелушение кожи", skin_types=["normal"]
        )
        product_generic = _mock_cosmetic(
            2, description="обычный крем", skin_types=["normal"]
        )
        engine = RecommendationEngine(user, analyse, [product_generic, product_matching])
        score_m = engine._calculate_score(product_matching)
        score_g = engine._calculate_score(product_generic)
        assert score_m > score_g, f"Product matching user's comment should score higher ({score_m} vs {score_g})"

    def test_comment_with_allergies_and_concerns(self):
        """Comment with both allergies and concerns is parsed correctly."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["sensitive"],
            characteristics={"allergies": "fragrance, paraben"},
            user_comment="Чувствительная кожа, беспокоит покраснение",
            blip_caption={
                "skin_type": "normal",
                "concerns": [{"name": "Redness", "score": 60}],
            },
        )
        product_bad = _mock_cosmetic(1, composition="aqua, parfum, methylparaben")
        product_good = _mock_cosmetic(
            2, composition="aqua, centella asiatica, panthenol",
            description="для чувствительной кожи, уменьшает покраснение",
            skin_types=["sensitive"],
        )
        engine = RecommendationEngine(user, analyse, [product_bad, product_good])
        ids = engine.generate_routine()
        assert 1 not in ids, "Product with fragrance and paraben must be blocked"
        assert 2 in ids, "Soothing product should be recommended"


# ---------------------------------------------------------------------------
# 8. END-TO-END ACCURACY TESTS
# ---------------------------------------------------------------------------

class TestOverallAccuracy:
    """
    End-to-end accuracy tests simulating realistic scenarios.
    Each test creates a realistic user profile and product catalog,
    then measures how many recommendations are actually relevant.
    """

    def _build_product_catalog(self) -> List[MagicMock]:
        """Build a diverse product catalog for testing."""
        products = []

        # Cleansers (cat 1)
        products.append(_mock_cosmetic(101, "Gentle Cleanser for Dry Skin",
            "aqua, glycerin, ceramide np, sodium hyaluronate", "gentle cleanser",
            "очищение для сухой кожи", category_id=1, skin_types=["dry", "sensitive"]))
        products.append(_mock_cosmetic(102, "Salicylic Acid Cleanser",
            "aqua, salicylic acid, zinc pca, niacinamide", "acne cleanser",
            "очищение для жирной кожи, от акне", category_id=1, skin_types=["oily"]))
        products.append(_mock_cosmetic(103, "Universal Cleanser",
            "aqua, glycerin, panthenol", "mild cleanser",
            "мягкое очищение", category_id=1, skin_types=["normal", "dry", "oily"]))

        # Toners (cat 2)
        products.append(_mock_cosmetic(201, "Hydrating Toner",
            "aqua, sodium hyaluronate, glycerin, aloe barbadensis", "hydrating toner",
            "тонизирование, увлажнение", category_id=2, skin_types=["dry", "normal"]))
        products.append(_mock_cosmetic(202, "BHA Toner",
            "aqua, salicylic acid, niacinamide", "pore toner",
            "тонизирование, сужение пор, против акне", category_id=2, skin_types=["oily"]))

        # Moisturizers (cat 3)
        products.append(_mock_cosmetic(301, "Rich Cream for Dry Skin",
            "aqua, squalane, ceramide np, hyaluronic acid, glycerin", "rich cream",
            "интенсивное увлажнение от сухости", category_id=3, skin_types=["dry"]))
        products.append(_mock_cosmetic(302, "Light Gel Moisturizer",
            "aqua, niacinamide, zinc pca, glycerin", "light gel moisturizer",
            "легкое увлажнение для жирной кожи", category_id=3, skin_types=["oily"]))
        products.append(_mock_cosmetic(303, "Anti-Redness Cream",
            "aqua, centella asiatica, panthenol, bisabolol, allantoin", "calming cream",
            "увлажнение, от покраснений", category_id=3, skin_types=["sensitive", "normal"]))

        # Nourishment (cat 4)
        products.append(_mock_cosmetic(401, "Retinol Serum",
            "aqua, retinol, sodium hyaluronate, tocopherol", "anti-aging serum",
            "питание, антивозрастной уход, от морщин", category_id=4, skin_types=["normal", "dry"], age=25))
        products.append(_mock_cosmetic(402, "Vitamin C Serum",
            "aqua, ascorbic acid, tocopherol, ferulic acid", "brightening serum",
            "питание, от пигментации и пятен", category_id=4, skin_types=["normal", "oily"]))
        products.append(_mock_cosmetic(403, "Peptide Serum",
            "aqua, copper tripeptide, palmitoyl pentapeptide, hyaluronic acid", "firming serum",
            "питание, укрепление кожи", category_id=4, skin_types=["normal", "dry"], age=30))

        # SPF (cat 5)
        products.append(_mock_cosmetic(501, "Light SPF 50",
            "aqua, titanium dioxide, zinc oxide, niacinamide", "sun protection",
            "защита от солнца", category_id=5, skin_types=["oily", "normal"]))
        products.append(_mock_cosmetic(502, "Moisturizing SPF 30",
            "aqua, titanium dioxide, glycerin, squalane", "sun protection hydrating",
            "защита от солнца, увлажнение", category_id=5, skin_types=["dry", "normal"]))

        # Eye care (cat 6)
        products.append(_mock_cosmetic(601, "Caffeine Eye Cream",
            "aqua, caffeine, camellia sinensis, hesperidin, peptide", "eye cream",
            "уход за кожей вокруг глаз, от мешков и темных кругов", category_id=6, skin_types=["normal", "dry", "oily"]))

        # Extra care (cat 8)
        products.append(_mock_cosmetic(801, "Snail Mucin Essence",
            "aqua, snail secretion filtrate, allantoin, panthenol", "scar treatment",
            "дополнительный уход, от рубцов и шрамов", category_id=8, skin_types=["normal", "sensitive"]))
        products.append(_mock_cosmetic(802, "AHA Peeling",
            "aqua, glycolic acid, lactic acid", "chemical peeling",
            "дополнительный уход, пилинг от пигментации", category_id=8, skin_types=["normal", "oily"], age=18))
        products.append(_mock_cosmetic(803, "Fragrance Moisturizer",
            "aqua, parfum, glycerin, dimethicone", "generic cream",
            "дополнительный уход", category_id=8, skin_types=["normal"]))

        return products

    def test_scenario_young_oily_acne(self):
        """
        Scenario: 20yo female, oily skin, acne + redness concerns.
        Expected: salicylic acid, niacinamide, zinc products preferred.
        Dry-only products should be excluded.
        """
        user = _mock_user(age=20, sex="female")
        analyse = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [
                    {"name": "Acne", "score": 68},
                    {"name": "Redness", "score": 55},
                ],
                "pore_visibility": 0.7,
            },
        )
        products = self._build_product_catalog()
        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()

        # Dry-only products must NOT be recommended
        dry_only_ids = {101, 301}  # Products exclusively for dry skin
        recommended_dry = set(ids) & dry_only_ids
        total = len(ids)
        accuracy = (total - len(recommended_dry)) / total if total else 0
        print(f"Young oily+acne scenario: {accuracy:.0%} accuracy, dry-only leaked={recommended_dry}, total={total}")
        assert accuracy >= 0.9, f"Accuracy {accuracy:.0%} below 90%"

    def test_scenario_mature_dry_wrinkles(self):
        """
        Scenario: 45yo female, dry skin, wrinkles + bags.
        Low hydration (VLM). Expected: retinol, hyaluronic acid, peptides.
        """
        user = _mock_user(age=45, sex="female")
        analyse = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={
                "skin_type": "dry",
                "concerns": [
                    {"name": "Wrinkles", "score": 65},
                    {"name": "Bags", "score": 50},
                ],
                "hydration_appearance": 0.3,
                "texture_quality": 0.4,
            },
        )
        products = self._build_product_catalog()
        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()

        # Products for dry, anti-aging should be preferred
        preferred_ids = {101, 201, 301, 401, 403, 502, 601}
        not_expected = {102, 202, 302}  # Oily skin products
        rec_preferred = len(set(ids) & preferred_ids)
        rec_wrong = len(set(ids) & not_expected)
        total = len(ids)
        accuracy = (total - rec_wrong) / total if total else 0
        print(f"Mature dry+wrinkles scenario: {accuracy:.0%} accuracy, preferred={rec_preferred}, wrong={rec_wrong}")
        assert accuracy >= 0.9, f"Accuracy {accuracy:.0%} below 90%"

    def test_scenario_allergies_with_concerns(self):
        """
        Scenario: User allergic to fragrance and retinol, has acne.
        Must exclude products with those ingredients, still recommend good alternatives.
        """
        user = _mock_user(age=28, sex="female")
        analyse = _mock_analyse(
            skin_conditions=["oily"],
            characteristics={"allergies": "fragrance, retinol"},
            blip_caption={
                "skin_type": "oily",
                "concerns": [{"name": "Acne", "score": 60}],
            },
        )
        products = self._build_product_catalog()
        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()

        # Fragrance product 803 and retinol product 401 must be excluded
        assert 803 not in ids, "Fragrance product must be excluded"
        assert 401 not in ids, "Retinol product must be excluded"
        # Should still have recommendations
        assert len(ids) > 0, "Should still recommend allergen-free products"
        print(f"Allergy+concern scenario: {len(ids)} products recommended, allergens excluded correctly")

    def test_scenario_sensitive_with_vlm_data(self):
        """
        Scenario: 30yo, sensitive skin, redness, poor hydration + texture from VLM.
        User comment mentions irritation.
        """
        user = _mock_user(age=30, sex="female")
        analyse = _mock_analyse(
            skin_conditions=["sensitive"],
            user_comment="Постоянное раздражение и сухость в Т-зоне",
            blip_caption={
                "skin_type": "normal",
                "concerns": [{"name": "Redness", "score": 62}],
                "hydration_appearance": 0.25,
                "texture_quality": 0.35,
                "analysis_sources": ["cnn", "vlm"],
            },
        )
        products = self._build_product_catalog()
        engine = RecommendationEngine(user, analyse, products)
        ids = engine.generate_routine()

        # Anti-redness/soothing products should be preferred
        assert 303 in ids or any(
            pid in ids for pid in [101, 201, 301]
        ), "Soothing/hydrating products should be recommended"
        print(f"Sensitive+VLM scenario: {len(ids)} products, profile hydration={engine.user_profile['hydration_level']}")

    def test_overall_accuracy_across_scenarios(self):
        """
        Aggregate accuracy test across multiple user profiles.
        A recommendation is 'appropriate' if:
        - Product skin types include any of the user's skin types, OR
        - Product is universal (compatible with 3+ skin types)
        - Product is NOT exclusively for a conflicting skin type
        """
        products = self._build_product_catalog()
        scenarios = [
            {
                "name": "Young oily + acne",
                "user": _mock_user(age=20, sex="female"),
                "analyse": _mock_analyse(
                    skin_conditions=["oily"],
                    blip_caption={"skin_type": "oily", "concerns": [{"name": "Acne", "score": 65}]},
                ),
                "good_skin_types": {"oily"},
                "bad_exclusive_types": {"dry"},
            },
            {
                "name": "Mature dry + wrinkles",
                "user": _mock_user(age=50, sex="female"),
                "analyse": _mock_analyse(
                    skin_conditions=["dry"],
                    blip_caption={"skin_type": "dry", "concerns": [{"name": "Wrinkles", "score": 60}], "hydration_appearance": 0.3},
                ),
                "good_skin_types": {"dry"},
                "bad_exclusive_types": {"oily"},
            },
            {
                "name": "Normal + spots",
                "user": _mock_user(age=30, sex="male"),
                "analyse": _mock_analyse(
                    skin_conditions=["normal"],
                    blip_caption={"skin_type": "normal", "concerns": [{"name": "Spots", "score": 55}]},
                ),
                "good_skin_types": {"normal"},
                "bad_exclusive_types": set(),
            },
            {
                "name": "Sensitive + redness",
                "user": _mock_user(age=25, sex="female"),
                "analyse": _mock_analyse(
                    skin_conditions=["sensitive"],
                    blip_caption={"skin_type": "normal", "concerns": [{"name": "Redness", "score": 60}]},
                ),
                "good_skin_types": {"sensitive", "normal"},
                "bad_exclusive_types": {"oily"},
            },
            {
                "name": "VLM-enriched oily + acne",
                "user": _mock_user(age=22, sex="female"),
                "analyse": _mock_analyse(
                    skin_conditions=["oily"],
                    blip_caption={
                        "skin_type": "oily",
                        "concerns": [{"name": "Acne", "score": 70}],
                        "pore_visibility": 0.7,
                        "vlm_observations": ["noticeable T-zone oiliness", "enlarged pores on nose"],
                        "analysis_sources": ["cnn", "vlm"],
                    },
                ),
                "good_skin_types": {"oily"},
                "bad_exclusive_types": {"dry"},
            },
            {
                "name": "Allergy-constrained + concerns",
                "user": _mock_user(age=28, sex="female"),
                "analyse": _mock_analyse(
                    skin_conditions=["normal"],
                    characteristics={"allergies": "fragrance, retinol"},
                    blip_caption={
                        "skin_type": "normal",
                        "concerns": [{"name": "Spots", "score": 55}],
                    },
                ),
                "good_skin_types": {"normal"},
                "bad_exclusive_types": set(),
            },
            {
                "name": "Male normal + acne",
                "user": _mock_user(age=35, sex="male"),
                "analyse": _mock_analyse(
                    skin_conditions=["normal"],
                    blip_caption={
                        "skin_type": "normal",
                        "concerns": [{"name": "Acne", "score": 50}],
                    },
                ),
                "good_skin_types": {"normal"},
                "bad_exclusive_types": set(),
            },
            {
                "name": "Young user (16) with age limits",
                "user": _mock_user(age=16, sex="female"),
                "analyse": _mock_analyse(
                    skin_conditions=["normal"],
                    blip_caption={"skin_type": "normal", "concerns": []},
                ),
                "good_skin_types": {"normal"},
                "bad_exclusive_types": set(),
            },
        ]

        total_recs = 0
        total_appropriate = 0

        for scenario in scenarios:
            engine = RecommendationEngine(scenario["user"], scenario["analyse"], products)
            ids = engine.generate_routine()

            appropriate = 0
            for pid in ids:
                prod = next(p for p in products if p.cosmetic_id == pid)
                prod_types = {st.skin_name.lower() for st in prod.skin_types}

                # Appropriate if: matches user type, or is multi-type (not exclusive mismatch)
                if prod_types & scenario["good_skin_types"]:
                    appropriate += 1
                elif len(prod_types) >= 2:
                    # Multi-type product: appropriate unless exclusively for a bad type
                    if not (prod_types <= scenario["bad_exclusive_types"]):
                        appropriate += 1

            total_recs += len(ids)
            total_appropriate += appropriate
            scenario_acc = appropriate / len(ids) if ids else 0
            print(f"  {scenario['name']}: {scenario_acc:.0%} ({appropriate}/{len(ids)})")

        overall_accuracy = total_appropriate / total_recs if total_recs else 0
        print(f"\nOVERALL ACCURACY: {overall_accuracy:.0%} ({total_appropriate}/{total_recs})")
        assert overall_accuracy >= 0.9, (
            f"Overall accuracy {overall_accuracy:.0%} is below 90% target"
        )


# ---------------------------------------------------------------------------
# 9. VLM OBSERVATIONS INTEGRATION TESTS
# ---------------------------------------------------------------------------

class TestVLMObservationsIntegration:
    """Tests that VLM observations are parsed and used for scoring."""

    def test_observation_dehydration_boosts_hydrating(self):
        """VLM observation mentioning dehydration boosts hydrating products."""
        user = _mock_user()
        analyse_with_obs = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={
                "skin_type": "dry",
                "concerns": [],
                "vlm_observations": ["noticeable dehydration around cheeks", "mild flaking"],
                "analysis_sources": ["cnn", "vlm"],
            },
        )
        analyse_without = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={"skin_type": "dry", "concerns": []},
        )
        product = _mock_cosmetic(
            1, composition="aqua, hyaluronic acid, glycerin", skin_types=["dry"]
        )
        engine_with = RecommendationEngine(user, analyse_with_obs, [product])
        engine_without = RecommendationEngine(user, analyse_without, [product])
        score_with = engine_with._calculate_score(product)
        score_without = engine_without._calculate_score(product)
        assert score_with > score_without, (
            f"VLM dehydration observation should boost score ({score_with} vs {score_without})"
        )

    def test_observation_oiliness_boosts_oil_control(self):
        """VLM observation about oiliness boosts oil-control products."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [],
                "vlm_observations": ["T-zone oily shine visible"],
                "analysis_sources": ["cnn", "vlm"],
            },
        )
        product = _mock_cosmetic(
            1, composition="aqua, niacinamide, zinc pca", skin_types=["oily"]
        )
        engine = RecommendationEngine(user, analyse, [product])
        score = engine._calculate_score(product)
        assert score > 20.0, f"Oily observation should boost oil-control product ({score})"

    def test_observation_sensitivity_boosts_calming(self):
        """VLM observation about irritation boosts calming products."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["sensitive"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [],
                "vlm_observations": ["visible irritation and inflammation on chin area"],
                "analysis_sources": ["cnn", "vlm"],
            },
        )
        product_calming = _mock_cosmetic(
            1, composition="aqua, centella asiatica, panthenol, bisabolol",
            skin_types=["sensitive"],
        )
        product_plain = _mock_cosmetic(
            2, composition="aqua, glycerin", skin_types=["sensitive"],
        )
        engine = RecommendationEngine(user, analyse, [product_plain, product_calming])
        score_calming = engine._calculate_score(product_calming)
        score_plain = engine._calculate_score(product_plain)
        assert score_calming > score_plain, "Calming product should score higher with irritation observation"

    def test_observations_stored_in_profile(self):
        """Verify VLM observations are extracted into user profile."""
        user = _mock_user()
        obs = ["dehydration visible", "some pigmentation"]
        analyse = _mock_analyse(
            blip_caption={
                "skin_type": "normal",
                "concerns": [],
                "vlm_observations": obs,
            },
        )
        engine = RecommendationEngine(user, analyse, [])
        assert engine.user_profile["vlm_observations"] == obs

    def test_no_vlm_observations_no_crash(self):
        """Empty or missing observations handled gracefully."""
        user = _mock_user()
        analyse = _mock_analyse(
            blip_caption={"skin_type": "normal", "concerns": []},
        )
        engine = RecommendationEngine(user, analyse, [])
        assert engine.user_profile["vlm_observations"] == []
        product = _mock_cosmetic(1, skin_types=["normal"])
        score = engine._calculate_score(product)
        assert score >= 0, "Should still produce valid score without observations"


# ---------------------------------------------------------------------------
# 10. STRENGTHS INTEGRATION TESTS
# ---------------------------------------------------------------------------

class TestStrengthsIntegration:
    def test_hydrated_strength_deprioritizes_hydration(self):
        """User with high hydration strength gets slightly lower score for hydration-only products."""
        user = _mock_user()
        analyse_strong = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [{"name": "Acne", "score": 60}],
                "strengths": [{"name": "Hydrated skin", "score": 88}],
                "hydration_appearance": 0.85,
            },
        )
        analyse_weak = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [{"name": "Acne", "score": 60}],
                "strengths": [],
                "hydration_appearance": 0.3,
            },
        )
        product_hydrating = _mock_cosmetic(
            1, composition="aqua, hyaluronic acid, glycerin, squalane",
            skin_types=["normal"],
        )
        engine_strong = RecommendationEngine(user, analyse_strong, [product_hydrating])
        engine_weak = RecommendationEngine(user, analyse_weak, [product_hydrating])
        score_strong = engine_strong._calculate_score(product_hydrating)
        score_weak = engine_weak._calculate_score(product_hydrating)
        assert score_weak > score_strong, (
            f"Dehydrated user should get higher hydration score ({score_weak} vs {score_strong})"
        )

    def test_strengths_stored_in_profile(self):
        """Verify strengths are extracted into user profile."""
        user = _mock_user()
        strengths = [{"name": "Clear skin", "score": 85}, {"name": "Hydrated skin", "score": 88}]
        analyse = _mock_analyse(
            blip_caption={
                "skin_type": "normal",
                "concerns": [],
                "strengths": strengths,
            },
        )
        engine = RecommendationEngine(user, analyse, [])
        assert engine.user_profile["strengths"] == strengths
        assert "clear skin" in engine.user_profile["strength_names"]
        assert "hydrated skin" in engine.user_profile["strength_names"]


# ---------------------------------------------------------------------------
# 11. ANALYSIS SOURCES CONFIDENCE TESTS
# ---------------------------------------------------------------------------

class TestAnalysisSourcesConfidence:
    def test_dual_source_higher_confidence(self):
        """Same concern should score higher with dual-source (CNN+VLM) than CNN-only."""
        user = _mock_user()
        analyse_dual = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [{"name": "Acne", "score": 65}],
                "analysis_sources": ["cnn", "vlm"],
            },
        )
        analyse_cnn = _mock_analyse(
            skin_conditions=["oily"],
            blip_caption={
                "skin_type": "oily",
                "concerns": [{"name": "Acne", "score": 65}],
                "analysis_sources": ["cnn"],
            },
        )
        product = _mock_cosmetic(
            1, composition="aqua, salicylic acid, niacinamide", skin_types=["oily"]
        )
        engine_dual = RecommendationEngine(user, analyse_dual, [product])
        engine_cnn = RecommendationEngine(user, analyse_cnn, [product])
        score_dual = engine_dual._calculate_score(product)
        score_cnn = engine_cnn._calculate_score(product)
        assert score_dual > score_cnn, (
            f"Dual-source should score higher ({score_dual} vs {score_cnn})"
        )

    def test_cnn_only_still_works(self):
        """CNN-only analysis still produces valid recommendations."""
        user = _mock_user()
        analyse = _mock_analyse(
            skin_conditions=["normal"],
            blip_caption={
                "skin_type": "normal",
                "concerns": [{"name": "Redness", "score": 55}],
                "analysis_sources": ["cnn"],
            },
        )
        product = _mock_cosmetic(
            1, composition="aqua, centella asiatica, panthenol", skin_types=["normal"]
        )
        engine = RecommendationEngine(user, analyse, [product])
        ids = engine.generate_routine()
        assert 1 in ids, "CNN-only analysis should still recommend relevant products"


# ---------------------------------------------------------------------------
# 12. EXPLICIT ACCURACY RATE REPORT
# ---------------------------------------------------------------------------

class TestAccuracyRate:
    """
    Explicit accuracy measurement across all dimensions.
    Prints a clear pass/fail rate for each scoring dimension.
    """

    def _build_test_catalog(self) -> List[MagicMock]:
        """Build a diverse product catalog covering all categories and ingredient types."""
        products = []
        # Cleansers (cat 1)
        products.append(_mock_cosmetic(101, "Gentle Cleanser Dry", "aqua, glycerin, ceramide np, sodium hyaluronate",
            "gentle cleanser", "очищение для сухой кожи", category_id=1, skin_types=["dry", "sensitive"]))
        products.append(_mock_cosmetic(102, "Salicylic Cleanser", "aqua, salicylic acid, zinc pca, niacinamide",
            "acne cleanser", "очищение для жирной кожи", category_id=1, skin_types=["oily"]))
        products.append(_mock_cosmetic(103, "Universal Cleanser", "aqua, glycerin, panthenol",
            "mild cleanser", "мягкое очищение", category_id=1, skin_types=["normal", "dry", "oily"]))
        # Toners (cat 2)
        products.append(_mock_cosmetic(201, "Hydrating Toner", "aqua, sodium hyaluronate, glycerin, aloe barbadensis",
            "hydrating toner", "тонизирование", category_id=2, skin_types=["dry", "normal"]))
        products.append(_mock_cosmetic(202, "BHA Toner", "aqua, salicylic acid, niacinamide",
            "pore toner", "тонизирование, от акне", category_id=2, skin_types=["oily"]))
        # Moisturizers (cat 3)
        products.append(_mock_cosmetic(301, "Rich Cream Dry", "aqua, squalane, ceramide np, hyaluronic acid",
            "rich cream", "увлажнение от сухости", category_id=3, skin_types=["dry"]))
        products.append(_mock_cosmetic(302, "Light Gel Oily", "aqua, niacinamide, zinc pca, glycerin",
            "light gel moisturizer", "увлажнение для жирной кожи", category_id=3, skin_types=["oily"]))
        products.append(_mock_cosmetic(303, "Anti-Redness Cream", "aqua, centella asiatica, panthenol, bisabolol",
            "calming cream", "от покраснений", category_id=3, skin_types=["sensitive", "normal"]))
        # Nourishment (cat 4)
        products.append(_mock_cosmetic(401, "Retinol Serum", "aqua, retinol, sodium hyaluronate",
            "anti-aging serum", "от морщин", category_id=4, skin_types=["normal", "dry"], age=25))
        products.append(_mock_cosmetic(402, "Vitamin C Serum", "aqua, ascorbic acid, tocopherol",
            "brightening serum", "от пигментации", category_id=4, skin_types=["normal", "oily"]))
        products.append(_mock_cosmetic(403, "Peptide Serum", "aqua, copper tripeptide, palmitoyl pentapeptide",
            "firming serum", "укрепление кожи", category_id=4, skin_types=["normal", "dry"], age=30))
        # SPF (cat 5)
        products.append(_mock_cosmetic(501, "Light SPF", "aqua, titanium dioxide, niacinamide",
            "sun protection", "защита от солнца", category_id=5, skin_types=["oily", "normal"]))
        products.append(_mock_cosmetic(502, "Moisturizing SPF", "aqua, titanium dioxide, squalane",
            "sun protection", "защита от солнца", category_id=5, skin_types=["dry", "normal"]))
        # Eye care (cat 6)
        products.append(_mock_cosmetic(601, "Caffeine Eye Cream", "aqua, caffeine, camellia sinensis, peptide",
            "eye cream", "от мешков", category_id=6, skin_types=["normal", "dry", "oily"]))
        # Extra care (cat 8)
        products.append(_mock_cosmetic(801, "Snail Essence", "aqua, snail secretion filtrate, allantoin, panthenol",
            "scar treatment", "от рубцов", category_id=8, skin_types=["normal", "sensitive"]))
        products.append(_mock_cosmetic(802, "AHA Peeling", "aqua, glycolic acid, lactic acid",
            "chemical peeling", "пилинг", category_id=8, skin_types=["normal", "oily"], age=18))
        products.append(_mock_cosmetic(803, "Fragrance Cream", "aqua, parfum, glycerin, dimethicone",
            "generic cream", "дополнительный уход", category_id=8, skin_types=["normal"]))
        # Allergen-containing products for testing
        products.append(_mock_cosmetic(804, "Paraben Cream", "aqua, methylparaben, propylparaben, glycerin",
            "cream", "уход", category_id=8, skin_types=["normal"]))
        products.append(_mock_cosmetic(805, "Retinol Night Cream", "aqua, retinol, retinyl palmitate",
            "night cream", "ночной уход", category_id=8, skin_types=["normal", "dry"], age=25))
        return products

    def test_accuracy_report(self):
        """
        Comprehensive accuracy report across all recommendation dimensions.
        Prints a formatted table with per-dimension accuracy.
        """
        products = self._build_test_catalog()

        # ---- DIMENSION 1: Allergy filtering ----
        allergy_total = 0
        allergy_blocked = 0
        allergen_tests = [
            ("парабен", {804}),  # methylparaben, propylparaben
            ("retinol", {401, 805}),  # retinol products
            ("fragrance", {803}),  # parfum
        ]
        for allergen, expected_blocked_ids in allergen_tests:
            user = _mock_user()
            analyse = _mock_analyse(
                characteristics={"allergies": allergen},
                blip_caption={"skin_type": "normal", "concerns": []},
            )
            engine = RecommendationEngine(user, analyse, products)
            ids = set(engine.generate_routine())
            for bid in expected_blocked_ids:
                allergy_total += 1
                if bid not in ids:
                    allergy_blocked += 1
        allergy_acc = (allergy_blocked / allergy_total * 100) if allergy_total else 100

        # ---- DIMENSION 2: Skin type matching ----
        skin_type_total = 0
        skin_type_correct = 0
        skin_tests = [
            (["oily"], {"oily"}, {"dry"}),
            (["dry"], {"dry"}, {"oily"}),
            (["sensitive"], {"sensitive", "normal"}, set()),
        ]
        for user_types, good_types, bad_exclusive in skin_tests:
            user = _mock_user()
            analyse = _mock_analyse(
                skin_conditions=user_types,
                blip_caption={"skin_type": user_types[0], "concerns": []},
            )
            engine = RecommendationEngine(user, analyse, products)
            ids = engine.generate_routine()
            for pid in ids:
                prod = next(p for p in products if p.cosmetic_id == pid)
                prod_types = {st.skin_name.lower() for st in prod.skin_types}
                skin_type_total += 1
                if prod_types & good_types:
                    skin_type_correct += 1
                elif len(prod_types) >= 2 and not (prod_types <= bad_exclusive):
                    skin_type_correct += 1
        skin_acc = (skin_type_correct / skin_type_total * 100) if skin_type_total else 100

        # ---- DIMENSION 3: Concern relevance ----
        concern_total = 0
        concern_correct = 0
        concern_tests = [
            ("Acne", ["salicylic acid", "niacinamide", "zinc pca"]),
            ("Wrinkles", ["retinol", "peptide", "sodium hyaluronate"]),
            ("Redness", ["centella asiatica", "panthenol", "bisabolol"]),
            ("Spots", ["ascorbic acid", "niacinamide", "glycolic acid"]),
        ]
        for concern_name, target_ingredients in concern_tests:
            user = _mock_user(age=35)
            analyse = _mock_analyse(
                skin_conditions=["normal"],
                blip_caption={
                    "skin_type": "normal",
                    "concerns": [{"name": concern_name, "score": 65}],
                },
            )
            engine = RecommendationEngine(user, analyse, products)
            # Compare: do skin-type-compatible targeted products rank in the top?
            all_scored = []
            for prod in products:
                s = engine._calculate_score(prod)
                if s >= 0:
                    comp = (prod.composition or "").lower()
                    has_target = any(ing in comp for ing in target_ingredients)
                    # Only count targeted products that are skin-type compatible
                    prod_types = {st.skin_name.lower() for st in prod.skin_types}
                    skin_compatible = "normal" in prod_types or len(prod_types) >= 3
                    all_scored.append({
                        "score": s, "targeted": has_target and skin_compatible,
                        "id": prod.cosmetic_id,
                    })
            all_scored.sort(key=lambda x: x["score"], reverse=True)
            top_cutoff = max(1, int(len(all_scored) * 0.6))
            top_set = all_scored[:top_cutoff]
            targeted_in_top = sum(1 for x in top_set if x["targeted"])
            total_targeted = sum(1 for x in all_scored if x["targeted"])
            if total_targeted > 0:
                concern_total += total_targeted
                concern_correct += targeted_in_top
        concern_acc = (concern_correct / concern_total * 100) if concern_total else 100

        # ---- DIMENSION 4: Age filtering ----
        age_total = 0
        age_correct = 0
        age_restricted_ids = {pid for pid, prod in
            [(p.cosmetic_id, p) for p in products] if prod.age and prod.age > 0}
        for test_age, should_exclude_age in [(16, 18), (16, 25), (16, 30)]:
            user = _mock_user(age=test_age)
            analyse = _mock_analyse(blip_caption={"skin_type": "normal", "concerns": []})
            engine = RecommendationEngine(user, analyse, products)
            ids = set(engine.generate_routine())
            for prod in products:
                if prod.age and prod.age > test_age:
                    age_total += 1
                    if prod.cosmetic_id not in ids:
                        age_correct += 1
        age_acc = (age_correct / age_total * 100) if age_total else 100

        # ---- DIMENSION 5: Chemical conflicts ----
        conflict_total = 0
        conflict_safe = 0
        conflict_scenarios = [
            {"concerns": [{"name": "Wrinkles", "score": 65}, {"name": "Acne", "score": 60}, {"name": "Spots", "score": 55}]},
            {"concerns": [{"name": "Wrinkles", "score": 70}, {"name": "Spots", "score": 65}]},
            {"concerns": [{"name": "Acne", "score": 65}, {"name": "Pigmentation", "score": 60}]},
        ]
        for scenario in conflict_scenarios:
            user = _mock_user(age=35)
            analyse = _mock_analyse(
                skin_conditions=["normal"],
                blip_caption={"skin_type": "normal", **scenario},
            )
            engine = RecommendationEngine(user, analyse, products)
            ids = engine.generate_routine()
            conflict_total += 1
            selected_actives = set()
            is_safe = True
            for pid in ids:
                prod = next(p for p in products if p.cosmetic_id == pid)
                actives = engine._get_product_actives(prod.composition)
                for a in actives:
                    conflicts = CONFLICTING_ACTIVES.get(a, [])
                    if any(c in selected_actives for c in conflicts):
                        is_safe = False
                selected_actives.update(actives)
            if is_safe:
                conflict_safe += 1
        conflict_acc = (conflict_safe / conflict_total * 100) if conflict_total else 100

        # ---- DIMENSION 6: VLM data usage ----
        vlm_total = 0
        vlm_correct = 0
        vlm_tests = [
            (0.2, HYDRATION_INGREDIENTS, "hydration"),
            (None, [], "pore"),  # pore_visibility=0.8
        ]
        # Test low hydration boosts hydrating products
        user = _mock_user()
        analyse_dehydrated = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={
                "skin_type": "dry", "concerns": [],
                "hydration_appearance": 0.2,
                "vlm_observations": ["significant dehydration visible"],
                "analysis_sources": ["cnn", "vlm"],
            },
        )
        analyse_hydrated = _mock_analyse(
            skin_conditions=["dry"],
            blip_caption={"skin_type": "dry", "concerns": [], "hydration_appearance": 0.9},
        )
        for prod in products:
            comp = (prod.composition or "").lower()
            if any(ing in comp for ing in HYDRATION_INGREDIENTS):
                vlm_total += 1
                engine_d = RecommendationEngine(user, analyse_dehydrated, [prod])
                engine_h = RecommendationEngine(user, analyse_hydrated, [prod])
                if engine_d._calculate_score(prod) > engine_h._calculate_score(prod):
                    vlm_correct += 1
        vlm_acc = (vlm_correct / vlm_total * 100) if vlm_total else 100

        # ---- AGGREGATE ----
        dimensions = [
            ("Allergy filtering", allergy_acc, allergy_blocked, allergy_total),
            ("Skin type matching", skin_acc, skin_type_correct, skin_type_total),
            ("Concern relevance", concern_acc, concern_correct, concern_total),
            ("Age filtering", age_acc, age_correct, age_total),
            ("Chemical conflicts", conflict_acc, conflict_safe, conflict_total),
            ("VLM data usage", vlm_acc, vlm_correct, vlm_total),
        ]

        total_correct = sum(d[2] for d in dimensions)
        total_checks = sum(d[3] for d in dimensions)
        overall_acc = (total_correct / total_checks * 100) if total_checks else 100

        print("\n" + "=" * 50)
        print("ACCURACY REPORT")
        print("=" * 50)
        for name, acc, correct, total in dimensions:
            status = "PASS" if acc >= 90 else "FAIL"
            print(f"  {name:<22s} {acc:5.1f}%  ({correct}/{total})  {status}")
        print("-" * 50)
        status = "PASS" if overall_acc >= 90 else "FAIL"
        print(f"  {'OVERALL':<22s} {overall_acc:5.1f}%  ({total_correct}/{total_checks})")
        print(f"  TARGET: >90%          {status}")
        print("=" * 50)

        assert allergy_acc == 100, f"Allergy filtering must be 100%, got {allergy_acc:.1f}%"
        assert conflict_acc == 100, f"Chemical conflicts must be 100% safe, got {conflict_acc:.1f}%"
        assert age_acc == 100, f"Age filtering must be 100%, got {age_acc:.1f}%"
        assert skin_acc >= 90, f"Skin type matching {skin_acc:.1f}% below 90%"
        assert concern_acc >= 90, f"Concern relevance {concern_acc:.1f}% below 90%"
        assert vlm_acc >= 90, f"VLM data usage {vlm_acc:.1f}% below 90%"
        assert overall_acc >= 90, f"Overall accuracy {overall_acc:.1f}% below 90%"


# ---------------------------------------------------------------------------
# 13. PROFILE BUILDING TESTS
# ---------------------------------------------------------------------------

class TestProfileBuilding:
    def test_profile_extracts_all_data(self):
        """Profile building correctly extracts all user data dimensions."""
        user = _mock_user(age=30, sex="male")
        analyse = _mock_analyse(
            skin_conditions=["oily", "sensitive"],
            characteristics={"allergies": "парабен, ланолин"},
            user_comment="Жирный блеск и воспаление в Т-зоне",
            blip_caption={
                "skin_type": "oily",
                "concerns": [
                    {"name": "Acne", "score": 70},
                    {"name": "Redness", "score": 45},
                ],
                "hydration_appearance": 0.6,
                "texture_quality": 0.5,
                "pore_visibility": 0.7,
                "vlm_observations": ["T-zone oiliness", "mild inflammation"],
                "strengths": [{"name": "Even tone", "score": 85}],
                "overall_score": 55,
                "analysis_sources": ["cnn", "vlm"],
            },
        )
        engine = RecommendationEngine(user, analyse, [])
        p = engine.user_profile

        assert p["age"] == 30
        assert p["sex"] == "male"
        assert "oily" in p["skin_types"]
        assert "sensitive" in p["skin_types"]
        assert "Acne" in p["concerns"]
        assert "Redness" in p["concerns"]
        assert p["concern_scores"]["Acne"] == 70
        assert p["concern_scores"]["Redness"] == 45
        assert p["hydration_level"] == 0.6
        assert p["texture_quality"] == 0.5
        assert p["pore_visibility"] == 0.7
        assert p["user_comment"] is not None
        assert len(p["allergies"]) >= 2
        # Expanded INCI names should include paraben variants
        assert any("paraben" in a for a in p["allergy_inci"])
        # New fields
        assert p["vlm_observations"] == ["T-zone oiliness", "mild inflammation"]
        assert p["strengths"] == [{"name": "Even tone", "score": 85}]
        assert "even tone" in p["strength_names"]
        assert p["overall_score"] == 55
        assert p["analysis_sources"] == ["cnn", "vlm"]

    def test_empty_analyse_defaults(self):
        """Profile with empty/null analyse fields has safe defaults."""
        user = _mock_user()
        analyse = _mock_analyse()
        engine = RecommendationEngine(user, analyse, [])
        p = engine.user_profile
        assert p["skin_types"] == ["normal"]
        assert p["concerns"] == []
        assert p["allergies"] == []
        assert p["hydration_level"] is None


# ---------------------------------------------------------------------------
# Run summary
# ---------------------------------------------------------------------------

if __name__ == "__main__":
    pytest.main([__file__, "-v", "--tb=short", "-s"])
