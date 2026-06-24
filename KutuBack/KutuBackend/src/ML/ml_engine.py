import pandas as pd
import numpy as np
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity
from typing import List, Optional, Dict

_df_cosmetics: Optional[pd.DataFrame] = None
_tfidf_matrix = None
_vectorizer: Optional[TfidfVectorizer] = None
_id_to_index = {}


def initialize_tf_idf_model(df: pd.DataFrame):
    global _df_cosmetics, _tfidf_matrix, _vectorizer, _id_to_index

    _df_cosmetics = df.copy()
    _df_cosmetics.reset_index(drop=True, inplace=True)

    max_pop = _df_cosmetics["popularity_score"].max()
    if max_pop > 0:
        _df_cosmetics["popularity_score"] = _df_cosmetics["popularity_score"] / max_pop
    else:
        _df_cosmetics["popularity_score"] = 0.0

    _id_to_index = {row["cosmetic_id"]: idx for idx, row in _df_cosmetics.iterrows()}

    _vectorizer = TfidfVectorizer(
        analyzer="word", ngram_range=(1, 3), min_df=1, stop_words="english"
    )
    _tfidf_matrix = _vectorizer.fit_transform(_df_cosmetics["overview"])
    print("ML System initialized with Hybrid capabilities.")


def get_similar_items(cosmetic_id: int, top_n: int = 10) -> List[int]:
    if _tfidf_matrix is None or cosmetic_id not in _id_to_index:
        return []

    idx = _id_to_index[cosmetic_id]
    cosine_sim = cosine_similarity(_tfidf_matrix[idx], _tfidf_matrix).flatten()

    # сходство текста с популярностью товара (80% на 20%)
    hybrid_score = (cosine_sim * 0.8) + (_df_cosmetics["popularity_score"].values * 0.2)
    hybrid_score[idx] = -1.0

    similar_indices = hybrid_score.argsort()[::-1][:top_n]
    return _df_cosmetics.iloc[similar_indices]["cosmetic_id"].tolist()


def get_recommendations_for_user(
    user_history_weights: Dict[int, float],
    user_skin_type_ids: List[int],
    top_n: int = 10,
) -> List[int]:
    if _tfidf_matrix is None or not user_history_weights:
        return []

    # индексы и их веса (насколько сильно юзеру нравится этот товар)
    valid_indices = []
    weights = []
    for c_id, w in user_history_weights.items():
        if c_id in _id_to_index:
            valid_indices.append(_id_to_index[c_id])
            weights.append(w)

    if not valid_indices:
        return []

    # среднее: если добавил в уход (вес 5), вектор влияет сильнее, чем просмотр (вес 1)
    user_profile_vector = np.average(
        _tfidf_matrix[valid_indices].toarray(), axis=0, weights=weights
    )

    cosine_sim = cosine_similarity([user_profile_vector], _tfidf_matrix).flatten()

    # гибридный скор: 80% совпадение с профилем + 20% мировая популярность
    hybrid_score = (cosine_sim * 0.8) + (_df_cosmetics["popularity_score"].values * 0.2)

    for idx in valid_indices:
        hybrid_score[idx] = -1.0

    candidate_indices = hybrid_score.argsort()[::-1]

    recommended_ids = []
    seen_categories = set()

    for idx in candidate_indices:
        row = _df_cosmetics.iloc[idx]
        c_id = row["cosmetic_id"]
        cat_id = row.get("category_id")
        product_skin_types = row.get("skin_type_ids", [])

        # фильтр по типу кожи
        if user_skin_type_ids and product_skin_types:
            # Если нет пересечений (товар не подходит)
            if not set(user_skin_type_ids).intersection(product_skin_types):
                continue

        if cat_id is not None and list(seen_categories).count(cat_id) >= 2:
            if len(recommended_ids) >= top_n - 3:
                pass
            else:
                continue

        recommended_ids.append(c_id)
        seen_categories.add(cat_id)

        if len(recommended_ids) >= top_n:
            break

    return recommended_ids


def get_weather_based_recommendations(
    weather_query: str,
    user_history_weights: Dict[int, float],
    user_skin_type_ids: List[int],
    top_n: int = 3,
) -> List[int]:
    """
    Гибридная рекомендация на основе погоды, профиля пользователя и популярности.
    """
    if _tfidf_matrix is None or _vectorizer is None or _df_cosmetics is None:
        return []

    weather_vector = _vectorizer.transform([weather_query]).toarray()
    weather_sim = cosine_similarity(weather_vector, _tfidf_matrix).flatten()

    user_profile_sim = np.zeros_like(weather_sim)
    if user_history_weights:
        valid_indices = []
        weights = []
        for c_id, w in user_history_weights.items():
            if c_id in _id_to_index:
                valid_indices.append(_id_to_index[c_id])
                weights.append(w)

        if valid_indices:
            user_profile_vector = np.average(
                _tfidf_matrix[valid_indices].toarray(), axis=0, weights=weights
            )
            user_profile_sim = cosine_similarity(
                [user_profile_vector], _tfidf_matrix
            ).flatten()

    hybrid_score = (
        (weather_sim * 0.5)
        + (user_profile_sim * 0.3)
        + (_df_cosmetics["popularity_score"].values * 0.2)
    )

    for c_id in user_history_weights.keys():
        if c_id in _id_to_index:
            hybrid_score[_id_to_index[c_id]] = -1.0

    # Сортируем индексы товаров по убыванию релевантности
    candidate_indices = hybrid_score.argsort()[::-1]

    recommended_ids = []

    # Список разрешенных категорий для советов
    allowed_categories = {
        "крем",
        "маска",
        "мист",
        "стик",
        "спрей",
        "пэды",
        "солнцезащитный крем",
        "сыворотка",
    }

    for idx in candidate_indices:
        row = _df_cosmetics.iloc[idx]
        c_id = row["cosmetic_id"]

        type_name = str(row.get("type_name", "")).lower()
        cat_name = str(row.get("category_name", "")).lower()
        full_category_info = f"{type_name} {cat_name}"

        if not any(allowed in full_category_info for allowed in allowed_categories):
            continue

        product_skin_types = row.get("skin_type_ids", [])

        if user_skin_type_ids and product_skin_types:
            if not set(user_skin_type_ids).intersection(product_skin_types):
                continue

        recommended_ids.append(int(c_id))

        if len(recommended_ids) >= top_n:
            break

    return recommended_ids
