import json
import re
from typing import List, Dict, Any, Set, Optional
from src.entities.cosmetics import Cosmetics
from src.entities.analyses import Analyse
from src.entities.users import User
from src.core.composition_utils import normalize_composition, fuzzy_inci_match

CATEGORIES_STEPS = {
    1: "Очищение",
    2: "Тонизирование",
    3: "Увлажнение",
    6: "Уход за кожей вокруг глаз",
    4: "Питание",
    5: "Защита от солнца (SPF)",
    8: "Дополнительный уход",
}

CONCERN_INGREDIENTS = {
    "Acne": [
        "salicylic acid",
        "niacinamide",
        "zinc pca",
        "melaleuca alternifolia",
        "centella asiatica",
        "sulfur",
    ],
    "Wrinkles": [
        "retinol",
        "retinyl palmitate",
        "peptide",
        "hydrolyzed collagen",
        "sodium hyaluronate",
        "bakuchiol",
    ],
    "Pigmentation": [
        "ascorbic acid",
        "arbutin",
        "tranexamic acid",
        "niacinamide",
        "glycyrrhiza glabra",
        "kojic acid",
    ],
    "Spots": [
        "ascorbic acid",
        "arbutin",
        "niacinamide",
        "glycolic acid",
        "lactic acid",
    ],
    "Redness": [
        "centella asiatica",
        "panthenol",
        "ceramide",
        "aloe barbadensis",
        "allantoin",
        "bisabolol",
        "madecassoside",
    ],
    "Bags": ["caffeine", "camellia sinensis", "hesperidin"],
    "Scar": [
        "snail secretion filtrate",
        "panthenol",
        "ceramide np",
        "allantoin",
        "asiaticoside",
    ],
}

# Ingredients beneficial for specific skin conditions from VLM analysis
HYDRATION_INGREDIENTS = [
    "hyaluronic acid",
    "sodium hyaluronate",
    "glycerin",
    "squalane",
    "ceramide",
    "panthenol",
    "aloe barbadensis",
]

TEXTURE_INGREDIENTS = [
    "glycolic acid",
    "lactic acid",
    "salicylic acid",
    "retinol",
    "niacinamide",
    "azelaic acid",
]

PORE_INGREDIENTS = [
    "niacinamide",
    "salicylic acid",
    "zinc pca",
    "kaolin",
    "charcoal",
    "clay",
]

# Common allergen INCI names for matching
# Keys are terms the user might type (Russian or English); values are INCI names to
# search for in product compositions.
COMMON_ALLERGENS = {
    # --- Russian allergen names ---
    "ланолин": ["lanolin", "lanolin alcohol"],
    "парабен": ["paraben", "methylparaben", "propylparaben", "butylparaben", "ethylparaben"],
    "формальдегид": ["formaldehyde", "dmdm hydantoin", "imidazolidinyl urea", "quaternium-15"],
    "сульфат": ["sodium lauryl sulfate", "sodium laureth sulfate", "sls", "sles", "ammonium lauryl sulfate"],
    "силикон": ["dimethicone", "cyclomethicone", "cyclopentasiloxane", "silicone"],
    "отдушка": ["fragrance", "parfum", "linalool", "limonene", "citronellol", "geraniol"],
    "краситель": ["ci 77", "ci 42", "ci 19", "colorant"],
    "спирт": ["alcohol denat", "ethanol", "isopropyl alcohol"],
    "этанол": ["ethanol", "alcohol denat"],                           # explicit ethanol form
    "бензиловый спирт": ["benzyl alcohol"],
    "эфирное масло": ["essential oil", "eucalyptus oil", "tea tree oil", "melaleuca alternifolia"],
    "масло чайного дерева": ["melaleuca alternifolia", "tea tree oil"],
    "ретинол": ["retinol", "retinal", "retinyl palmitate", "retinyl acetate"],
    "ниацинамид": ["niacinamide"],
    "токоферол": ["tocopherol", "tocopheryl acetate"],
    "пропиленгликоль": ["propylene glycol"],
    "цинк": ["zinc pca", "zinc oxide", "zinc sulfate"],
    "аскорбиновая кислота": ["ascorbic acid", "sodium ascorbyl phosphate", "magnesium ascorbyl phosphate"],
    "гиалуроновая кислота": ["hyaluronic acid", "sodium hyaluronate"],
    "пчелиный воск": ["cera alba", "beeswax"],
    "бензофенон": ["benzophenone", "oxybenzone"],                    # sunscreen allergen
    "аромат": ["fragrance", "parfum"],                               # alternative to "отдушка"
    # --- English allergen names ---
    "lanolin": ["lanolin", "lanolin alcohol"],
    "paraben": ["paraben", "methylparaben", "propylparaben", "butylparaben", "ethylparaben"],
    "formaldehyde": ["formaldehyde", "dmdm hydantoin", "imidazolidinyl urea"],
    "sulfate": ["sodium lauryl sulfate", "sodium laureth sulfate", "sls", "sles"],
    "silicone": ["dimethicone", "cyclomethicone", "silicone"],
    "fragrance": ["fragrance", "parfum", "linalool", "limonene"],
    "alcohol": ["alcohol denat", "ethanol", "isopropyl alcohol"],
    "retinol": ["retinol", "retinal", "retinyl palmitate"],
    "niacinamide": ["niacinamide"],
    "tocopherol": ["tocopherol", "tocopheryl acetate"],
    "propylene glycol": ["propylene glycol"],
    "benzyl alcohol": ["benzyl alcohol"],
}

# VLM observation text -> (signal_type, weight) for scoring
VLM_OBSERVATION_SIGNALS = {
    "dehydra": ("hydration_boost", 0.6),
    "dry": ("hydration_boost", 0.4),
    "oily": ("oil_control_boost", 0.5),
    "shine": ("oil_control_boost", 0.4),
    "rough": ("texture_boost", 0.5),
    "uneven": ("texture_boost", 0.4),
    "pore": ("pore_boost", 0.5),
    "enlarg": ("pore_boost", 0.5),
    "sensitive": ("calming_boost", 0.5),
    "irritat": ("calming_boost", 0.5),
    "inflam": ("calming_boost", 0.6),
    "pigment": ("brightening_boost", 0.5),
    "dark spot": ("brightening_boost", 0.5),
    "acne": ("acne_boost", 0.5),
    "breakout": ("acne_boost", 0.5),
    "wrinkle": ("anti_aging_boost", 0.5),
    "fine line": ("anti_aging_boost", 0.4),
    "scar": ("scar_boost", 0.5),
}

SIGNAL_INGREDIENTS = {
    "hydration_boost": [
        "hyaluronic acid",
        "sodium hyaluronate",
        "glycerin",
        "squalane",
        "ceramide",
        "panthenol",
        "aloe barbadensis",
    ],
    "oil_control_boost": ["niacinamide", "zinc pca", "salicylic acid", "kaolin"],
    "texture_boost": [
        "glycolic acid",
        "lactic acid",
        "salicylic acid",
        "retinol",
        "niacinamide",
        "azelaic acid",
    ],
    "pore_boost": [
        "niacinamide",
        "salicylic acid",
        "zinc pca",
        "kaolin",
        "charcoal",
        "clay",
    ],
    "calming_boost": [
        "centella asiatica",
        "panthenol",
        "bisabolol",
        "allantoin",
        "madecassoside",
        "ceramide",
    ],
    "brightening_boost": [
        "ascorbic acid",
        "arbutin",
        "niacinamide",
        "tranexamic acid",
        "kojic acid",
    ],
    "acne_boost": [
        "salicylic acid",
        "niacinamide",
        "zinc pca",
        "melaleuca alternifolia",
        "centella asiatica",
        "sulfur",
    ],
    "anti_aging_boost": [
        "retinol",
        "retinyl palmitate",
        "peptide",
        "hydrolyzed collagen",
        "sodium hyaluronate",
        "bakuchiol",
    ],
    "scar_boost": [
        "snail secretion filtrate",
        "panthenol",
        "ceramide np",
        "allantoin",
        "asiaticoside",
    ],
}

ACTIVES_MAPPING = {
    "RETINOL": ["retinol", "retinal", "retinyl"],
    "VITAMIN_C": [
        "ascorbic acid",
        "sodium ascorbyl phosphate",
        "magnesium ascorbyl phosphate",
    ],
    "AHA_BHA": ["salicylic acid", "glycolic acid", "lactic acid", "mandelic acid"],
    "PEPTIDES": ["peptide", "copper tripeptide", "palmitoyl pentapeptide"],
}

# Граф несовместимости активов
CONFLICTING_ACTIVES = {
    "RETINOL": ["AHA_BHA", "VITAMIN_C"],
    "AHA_BHA": ["RETINOL", "VITAMIN_C", "PEPTIDES"],
    "VITAMIN_C": ["RETINOL", "AHA_BHA", "PEPTIDES"],
    "PEPTIDES": ["AHA_BHA", "VITAMIN_C"],
}


class RecommendationEngine:
    def __init__(
        self, user: User, user_analyse: Analyse, all_cosmetics: List[Cosmetics]
    ):
        self.user = user
        self.analyse = user_analyse
        self.cosmetics = all_cosmetics
        self.user_profile = self._build_user_profile()

    def _build_user_profile(self) -> Dict[str, Any]:

        user_age = self.user.age if self.user.age is not None else 25
        profile = {
            "age": user_age,
            "sex": (self.user.sex or "female").lower(),
            "allergies": [],
            "skin_types": (
                [st.skin_name.lower() for st in self.analyse.skin_conditions]
                if self.analyse.skin_conditions
                else []
            ),
            "concerns": [],
            "concern_scores": {},
            "ml_skin_type": None,
            "hydration_level": None,
            "texture_quality": None,
            "pore_visibility": None,
            "user_comment": None,
            "vlm_observations": [],
            "strengths": [],
            "strength_names": set(),
            "overall_score": None,
            "analysis_sources": [],
        }

        if self.analyse.characteristics and isinstance(
            self.analyse.characteristics, dict
        ):
            raw_allergies = self.analyse.characteristics.get("allergies", "")
            if raw_allergies:
                profile["allergies"] = self._parse_allergy_text(raw_allergies)

        if self.analyse.user_comment:
            profile["user_comment"] = self.analyse.user_comment
            comment_allergies = self._extract_allergies_from_comment(
                self.analyse.user_comment
            )
            for a in comment_allergies:
                if a not in profile["allergies"]:
                    profile["allergies"].append(a)

        profile["allergy_inci"] = self._expand_allergens(profile["allergies"])

        if self.analyse.blip_caption and self.analyse.blip_caption != "None":
            try:
                nn_data = json.loads(self.analyse.blip_caption)

                # ML-detected skin type
                if "skin_type" in nn_data:
                    profile["ml_skin_type"] = nn_data["skin_type"].lower()
                    if not profile["skin_types"]:
                        profile["skin_types"].append(nn_data["skin_type"].lower())

                if "concerns" in nn_data:
                    for c in nn_data["concerns"]:
                        name = c["name"]
                        score = c.get("score", 50)
                        profile["concerns"].append(name)
                        profile["concern_scores"][name] = score

                # VLM-specific data
                if "hydration_appearance" in nn_data:
                    profile["hydration_level"] = nn_data["hydration_appearance"]
                if "texture_quality" in nn_data:
                    profile["texture_quality"] = nn_data["texture_quality"]
                if "pore_visibility" in nn_data:
                    profile["pore_visibility"] = nn_data["pore_visibility"]

                # VLM observations, strengths, overall score, analysis sources
                if "vlm_observations" in nn_data:
                    profile["vlm_observations"] = nn_data["vlm_observations"]
                if "strengths" in nn_data:
                    profile["strengths"] = nn_data["strengths"]
                    profile["strength_names"] = {
                        s["name"].lower() for s in nn_data["strengths"]
                    }
                if "overall_score" in nn_data:
                    profile["overall_score"] = nn_data["overall_score"]
                if "analysis_sources" in nn_data:
                    profile["analysis_sources"] = nn_data["analysis_sources"]

            except json.JSONDecodeError:
                pass

        if not profile["skin_types"]:
            profile["skin_types"] = ["normal"]

        return profile

    def _parse_allergy_text(self, text: str) -> List[str]:
        """Parse free-form allergy text into individual allergen tokens."""
        if not text:
            return []
        text = text.lower().strip()
        # Split by common separators
        parts = re.split(r"[,;/\n]+", text)
        allergens = []
        for part in parts:
            cleaned = part.strip()
            if len(cleaned) > 1:
                allergens.append(cleaned)
        return allergens

    def _extract_allergies_from_comment(self, comment: str) -> List[str]:
        """Legacy: extract allergies from user_comment text via regex."""
        if not comment:
            return []
        comment = comment.lower()
        allergies = []
        if "аллергия на" in comment or "allergy to" in comment:
            match = re.search(r"(аллергия на|allergy to)\s+([а-яa-z\,\s]+)", comment)
            if match:
                words = match.group(2).replace(",", " ").split()
                allergies.extend([w.strip() for w in words if len(w) > 3])
        return allergies

    def _expand_allergens(self, allergens: List[str]) -> List[str]:
        """Expand user-provided allergen names to INCI names for composition matching."""
        expanded = list(allergens)  # keep originals
        for allergen in allergens:
            allergen_lower = allergen.lower()
            for keyword, inci_list in COMMON_ALLERGENS.items():
                if self._fuzzy_match(keyword, allergen_lower):
                    expanded.extend(inci_list)
        return list(set(expanded))

    @staticmethod
    def _fuzzy_match(a: str, b: str) -> bool:
        """Check if two words match, accounting for declension (shared stem of 4+ chars)."""
        if a in b or b in a:
            return True
        # Prefix/stem match for Russian declension: compare first N-1 chars
        min_len = min(len(a), len(b))
        if min_len >= 4 and a[: min_len - 1] == b[: min_len - 1]:
            return True
        return False

    def _parse_vlm_observations(self, observations: List[str]) -> Dict[str, float]:
        """Parse VLM observation strings into signal_type -> max_weight dict."""
        signals: Dict[str, float] = {}
        combined = " ".join(observations).lower()
        for keyword, (signal_type, weight) in VLM_OBSERVATION_SIGNALS.items():
            if keyword in combined:
                signals[signal_type] = max(signals.get(signal_type, 0.0), weight)
        return signals

    def _get_product_actives(self, composition: str) -> Set[str]:
        """Определяет, какие сильные активы есть в составе продукта.
        Использует нечёткое сопоставление для устойчивости к опечаткам при OCR."""
        found_actives = set()
        if not composition:
            return found_actives

        comp_words = normalize_composition(composition).split()
        for active_group, inci_names in ACTIVES_MAPPING.items():
            if any(fuzzy_inci_match(inci, comp_words) for inci in inci_names):
                found_actives.add(active_group)
        return found_actives

    def _calculate_score(self, product: Cosmetics) -> float:
        score = 10.0

        full_text = f"{product.product_name} {product.description} {product.composition} {product.purpose}".lower()
        composition_text = (product.composition or "").lower()
        # Pre-compute normalized word list once for all fuzzy checks below
        comp_words = normalize_composition(composition_text).split()

        # Allergen check: use fuzzy matching (threshold 0.85) so that single-char
        # OCR substitutions in scanned compositions do not cause allergens to be missed.
        for allergen in self.user_profile["allergy_inci"]:
            if fuzzy_inci_match(allergen, comp_words, threshold=0.85):
                return -5000.0

        # Raw user-typed allergen names (may be Russian) — kept as exact substring
        # match because Russian text won't appear in Latin composition anyway.
        for allergen in self.user_profile["allergies"]:
            if allergen in composition_text or allergen in full_text:
                return -5000.0

        if product.age and self.user_profile["age"] < product.age:
            return -5000.0

        product_skin_types = [st.skin_name.lower() for st in product.skin_types]
        user_skin_types = self.user_profile["skin_types"]

        if not product_skin_types:
            score += 5.0
        else:
            skin_match = any(st in product_skin_types for st in user_skin_types)
            if skin_match:
                score += 40.0
            else:
                score -= 15.0

        concern_scores = self.user_profile["concern_scores"]
        for concern in self.user_profile["concerns"]:
            severity = concern_scores.get(concern, 50)
            multiplier = 0.5 + (severity / 75.0)

            if concern.lower() in full_text:
                score += 20.0 * multiplier

            ingredients = CONCERN_INGREDIENTS.get(concern, [])
            if any(fuzzy_inci_match(ing, comp_words) for ing in ingredients):
                score += 15.0 * multiplier

        hydration = self.user_profile["hydration_level"]
        if hydration is not None and hydration < 0.5:
            if any(fuzzy_inci_match(ing, comp_words) for ing in HYDRATION_INGREDIENTS):
                score += 15.0 * (1.0 - hydration)

        pore_vis = self.user_profile["pore_visibility"]
        if pore_vis is not None and pore_vis > 0.5:
            if any(fuzzy_inci_match(ing, comp_words) for ing in PORE_INGREDIENTS):
                score += 10.0 * pore_vis

        comment = self.user_profile["user_comment"]
        if comment:
            keywords = self._extract_comment_keywords(comment.lower())
            for kw in keywords:
                if kw in full_text:
                    score += 10.0

        is_female = self.user_profile["sex"] in ["female", "женский"]
        concerns = self.user_profile["concerns"]

        if is_female:
            if any(c in concerns for c in ["Acne", "Redness"]):
                female_boost = [
                    "niacinamide",
                    "salicylic acid",
                    "zinc pca",
                    "centella asiatica",
                ]
                if any(fuzzy_inci_match(ing, comp_words) for ing in female_boost):
                    score += 12.0
        else:
            male_boost = [
                "aloe barbadensis",
                "panthenol",
                "allantoin",
                "bisabolol",
                "centella asiatica",
            ]
            if any(fuzzy_inci_match(ing, comp_words) for ing in male_boost):
                score += 12.0
            if "oily" in user_skin_types and product.type in [
                "Гель",
                "Сыворотка",
                "Эмульсия",
            ]:
                score += 5.0

        return score

    def _extract_comment_keywords(self, comment: str) -> List[str]:
        """Extract meaningful keywords from user comment for matching.
        Uses stem matching (first 4+ chars) to handle Russian declension."""
        skin_keywords_ru = [
            "сухость",
            "жирность",
            "шелушение",
            "покраснение",
            "прыщи",
            "акне",
            "морщины",
            "пигментация",
            "пятна",
            "рубцы",
            "поры",
            "чувствительность",
            "раздражение",
            "стянутость",
            "блеск",
            "воспаление",
            "угри",
            "обезвоженность",
            "тусклость",
            "отечность",
            "мешки",
        ]
        skin_keywords_en = [
            "dryness",
            "oiliness",
            "flaking",
            "redness",
            "acne",
            "pimples",
            "wrinkles",
            "pigmentation",
            "spots",
            "scars",
            "pores",
            "sensitivity",
            "irritation",
            "tightness",
            "oily",
            "inflammation",
            "dehydration",
            "dullness",
            "puffiness",
            "bags",
        ]
        found = []
        comment_words = re.findall(r"[а-яёa-z]{4,}", comment.lower())
        for kw in skin_keywords_ru + skin_keywords_en:
            # Direct substring match
            if kw in comment:
                found.append(kw)
                continue
            # Stem match: check if any comment word shares a stem with keyword
            kw_stem = kw[: max(4, len(kw) - 2)]
            for word in comment_words:
                if word.startswith(kw_stem) or kw.startswith(
                    word[: max(4, len(word) - 2)]
                ):
                    found.append(kw)
                    break
        return found

    def _has_conflict(self, product_actives: set, global_actives: set) -> bool:
        """Проверяет, конфликтуют ли активы нового продукта с уже выбранными в рутину."""
        for active in product_actives:
            conflicts = CONFLICTING_ACTIVES.get(active, [])
            if any(c in global_actives for c in conflicts):
                return True
        return False

    def _select_with_diversity(
        self, candidates: List[Dict[str, Any]], max_count: int = 5
    ) -> List[Dict[str, Any]]:
        """Select up to max_count products ensuring price tier and brand diversity.

        Pass 1 — one product per price tier (low/mid/high), different brands preferred.
        Pass 2 — fill remaining slots by score, still preferring new brands.
        Pass 3 — if still < 3, allow duplicate brands to reach the minimum.
        Within-step active conflicts are also avoided so alternatives don't clash.
        """
        if not candidates:
            return []

        # Compute relative price tiers for this category
        prices = [c["product"].price for c in candidates if c["product"].price]
        if prices and max(prices) - min(prices) >= 500:
            lo, hi = min(prices), max(prices)
            span = (hi - lo) / 3

            def tier(p: int) -> str:
                if p <= lo + span:
                    return "low"
                if p <= lo + 2 * span:
                    return "mid"
                return "high"

        else:

            def tier(p: int) -> str:  # no meaningful price spread
                return "mid"

        buckets: Dict[str, List[Dict[str, Any]]] = {"low": [], "mid": [], "high": []}
        for item in candidates:
            buckets[tier(item["product"].price or 0)].append(item)

        selected: List[Dict[str, Any]] = []
        used_brands: Set[str] = set()
        within_actives: Set[str] = set()

        def try_add(item: Dict[str, Any]) -> bool:
            prod = item["product"]
            actives = self._get_product_actives(prod.composition)
            if self._has_conflict(actives, within_actives):
                return False
            selected.append(item)
            within_actives.update(actives)
            brand = prod.brand.brand_name if prod.brand else f"u_{prod.cosmetic_id}"
            used_brands.add(brand)
            return True

        # Pass 1 — best from each tier, prefer unseen brands
        for t in ("low", "mid", "high"):
            for item in buckets[t]:
                if len(selected) >= max_count:
                    break
                prod = item["product"]
                brand = prod.brand.brand_name if prod.brand else f"u_{prod.cosmetic_id}"
                if brand not in used_brands:
                    if try_add(item):
                        break

        # Pass 2 — fill up to max_count by score, still prefer new brands
        remaining = [c for c in candidates if c not in selected]
        remaining.sort(key=lambda x: x["score"], reverse=True)
        for item in remaining:
            if len(selected) >= max_count:
                break
            prod = item["product"]
            brand = prod.brand.brand_name if prod.brand else f"u_{prod.cosmetic_id}"
            if brand not in used_brands:
                try_add(item)

        # Pass 3 — allow duplicate brands to reach minimum of 3
        if len(selected) < 3:
            for item in remaining:
                if len(selected) >= max_count:
                    break
                if item not in selected:
                    try_add(item)

        return selected

    def generate_routine(self) -> List[int]:
        """Формирует уход: 3-5 продуктов на выбор с разными ценовыми диапазонами."""
        categorized_candidates = {cat_id: [] for cat_id in CATEGORIES_STEPS.keys()}

        for product in self.cosmetics:
            # Защита от продуктов с неизвестными категориями
            if product.category_id not in CATEGORIES_STEPS:
                continue

            score = self._calculate_score(product)
            if score >= 0:
                categorized_candidates[product.category_id].append(
                    {"score": score, "product": product}
                )

        for cat_id in categorized_candidates:
            categorized_candidates[cat_id].sort(key=lambda x: x["score"], reverse=True)

        recommended_ids = []
        global_actives: Set[str] = set()

        for cat_id in CATEGORIES_STEPS.keys():
            conflict_free = [
                item
                for item in categorized_candidates[cat_id]
                if not self._has_conflict(
                    self._get_product_actives(item["product"].composition),
                    global_actives,
                )
            ]

            if not conflict_free and categorized_candidates[cat_id]:
                conflict_free = categorized_candidates[cat_id]

            selected_items = self._select_with_diversity(conflict_free, max_count=5)

            if selected_items and cat_id in [3, 4, 6, 8]:
                best_actives = self._get_product_actives(
                    selected_items[0]["product"].composition
                )
                global_actives.update(best_actives)

            recommended_ids.extend(
                item["product"].cosmetic_id for item in selected_items
            )

        return recommended_ids
