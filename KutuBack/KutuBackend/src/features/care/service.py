import logging
from datetime import date
from fastapi import HTTPException, status
from src.core.i18n import Language, localize_obj
from src.features.care.model import AddCareItemRequest
from src.features.cosmetics.repository import get_product_by_id
from src.core.composition_utils import normalize_composition, fuzzy_inci_match

logger = logging.getLogger(__name__)
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.exc import SQLAlchemyError
from typing import List
from src.features.care.model import (
    SaveCareRequest,
    CareItemResponse,
    DailyLogResponse,
    DailyStatResponse,
    ToggleRoutineLogRequest,
)
from src.features.care.repository import (
    clear_user_care_routine,
    insert_care_items,
    get_care_items_by_user,
    get_care_item_by_id,
    delete_care_item_by_id,
    get_logs_for_date,
    get_completed_stats_for_period,
    upsert_routine_log,
    get_cosmetics_data_map,
    get_user_cosmetics_data_map,
    get_user_cosmetic_for_care,
)
from src.features.user_cosmetics.repository import get_user_cosmetic_by_id
from src.features.user_cosmetics.service import delete_cosmetic_photo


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

CONFLICTING_ACTIVES = {
    "RETINOL": ["AHA_BHA", "VITAMIN_C"],
    "AHA_BHA": ["RETINOL", "VITAMIN_C", "PEPTIDES"],
    "VITAMIN_C": ["RETINOL", "AHA_BHA", "PEPTIDES"],
    "PEPTIDES": ["AHA_BHA", "VITAMIN_C"],
}

MULTIPLE_CATEGORIES = {
    "Очищение",
    "Увлажнение",
    "Питание",
    "Дополнительный уход",
}


def _determine_period_by_category(category_name: str) -> str:

    cat_lower = category_name.lower()

    if "spf" in cat_lower or "защита от солнца" in cat_lower:
        return "morning"
    if "питание" in cat_lower:
        return "evening"
    elif "дополнительный" in cat_lower:
        return "weekly"
    else:
        return "both"


async def save_user_care(
    db: AsyncSession, user_id: int, request: SaveCareRequest
) -> dict:
    logger.debug(
        "Saving care routine for user_id=%s: %d items", user_id, len(request.items)
    )
    try:
        await clear_user_care_routine(db, user_id)

        cosmetic_ids = [
            item.cosmetic_id for item in request.items if item.cosmetic_id is not None
        ]
        user_cosmetic_ids = [
            item.user_cosmetic_id
            for item in request.items
            if item.user_cosmetic_id is not None
        ]

        cosmetics_data = await get_cosmetics_data_map(db, cosmetic_ids)
        user_cosmetics_data = await get_user_cosmetics_data_map(db, user_cosmetic_ids)

        global_actives: set = set()
        processed_items: list = []
        items_to_insert = []

        for item in request.items:
            if item.cosmetic_id is not None:
                cat_name, composition, product_name = cosmetics_data.get(
                    item.cosmetic_id, ("Обычный уход", "", "Неизвестный продукт")
                )
                cosmetic_id = item.cosmetic_id
                user_cosmetic_id = None
            elif item.user_cosmetic_id is not None:
                cat_name, composition, product_name = user_cosmetics_data.get(
                    item.user_cosmetic_id, ("Обычный уход", "", "Неизвестный продукт")
                )
                cosmetic_id = None
                user_cosmetic_id = item.user_cosmetic_id
            else:
                logger.warning(
                    "CareItemCreate has neither cosmetic_id nor user_cosmetic_id, skipping"
                )
                continue

            item_actives = get_product_actives(composition)
            conflicting = find_conflicting_actives(item_actives, global_actives)
            if conflicting:
                names = _names_for_conflicting_actives(conflicting, processed_items)
                names_str = ", ".join(f"«{n}»" for n in names)
                raise HTTPException(
                    status_code=status.HTTP_400_BAD_REQUEST,
                    detail={
                        "code": "CONFLICT",
                        "message": f"Состав средства конфликтует с: {names_str}.",
                        "conflicting_products": names,
                    },
                )
            global_actives.update(item_actives)
            processed_items.append((product_name, item_actives))

            period = _determine_period_by_category(cat_name)
            logger.debug(
                "Care item prepared: user_id=%s, cosmetic_id=%s, user_cosmetic_id=%s, step=%s, period=%s",
                user_id,
                cosmetic_id,
                user_cosmetic_id,
                item.step,
                period,
            )
            items_to_insert.append(
                {
                    "user_id": user_id,
                    "step": item.step,
                    "cosmetic_id": cosmetic_id,
                    "user_cosmetic_id": user_cosmetic_id,
                    "period": period,
                }
            )

        await insert_care_items(db, items_to_insert)
        await db.commit()

        logger.info(
            "Care routine saved for user_id=%s: %d items inserted",
            user_id,
            len(items_to_insert),
        )
        return {"status": "success", "message": "План ухода успешно сохранен."}

    except HTTPException:
        raise
    except Exception as e:
        logger.error(
            "Unexpected error saving care routine for user_id=%s: %s", user_id, str(e)
        )
        await db.rollback()
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Непредвиденная ошибка: {str(e)}",
        )


async def fetch_user_care(
    db: AsyncSession, user_id: int, lang: Language = Language.RU
) -> List[CareItemResponse]:
    """
    Получает текущий уход пользователя.
    """
    logger.debug("Fetching care routine for user_id=%s (lang=%s)", user_id, lang.value)
    try:
        care_records = await get_care_items_by_user(db, user_id)
        result = list(care_records)
        if lang != Language.RU:
            for item in result:
                if item.cosmetic is not None:
                    await localize_obj(db, item.cosmetic, ("product_name",), lang)
        logger.info("Fetched %d care items for user_id=%s", len(result), user_id)
        return [CareItemResponse.model_validate(item) for item in result]
    except SQLAlchemyError as e:
        logger.error(
            "Database error fetching care routine for user_id=%s: %s", user_id, str(e)
        )
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Ошибка при получении ухода: {str(e)}",
        )


async def remove_care_item(db: AsyncSession, user_id: int, care_id: int) -> dict:
    """
    Удаляет одно средство из плана ухода.
    Если средство — пользовательское (user_cosmetic), удаляет и его запись из user_cosmetics.
    """
    logger.debug("Removing care item care_id=%s for user_id=%s", care_id, user_id)
    try:
        care_item = await get_care_item_by_id(db, user_id, care_id)
        if not care_item:
            logger.info(
                "Care item not found or not owned: care_id=%s, user_id=%s",
                care_id,
                user_id,
            )
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="Средство в уходе не найдено или не принадлежит вам.",
            )

        photo_to_delete = None

        if care_item.user_cosmetic_id:
            uc = await get_user_cosmetic_by_id(db, user_id, care_item.user_cosmetic_id)

            await db.delete(care_item)

            if uc:
                photo_to_delete = uc.photo
                await db.delete(uc)
        else:
            await db.delete(care_item)

        await db.commit()

        if photo_to_delete:
            await delete_cosmetic_photo(photo_to_delete)

        logger.info("Care item removed: care_id=%s, user_id=%s", care_id, user_id)
        return {"status": "success", "message": "Средство успешно удалено из ухода."}

    except HTTPException:
        raise
    except SQLAlchemyError as e:
        logger.error(
            "Database error removing care item care_id=%s for user_id=%s: %s",
            care_id,
            user_id,
            str(e),
        )
        await db.rollback()
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Ошибка при удалении средства: {str(e)}",
        )


async def toggle_routine_step(
    db: AsyncSession, user_id: int, request: ToggleRoutineLogRequest
) -> dict:
    logger.debug(
        "Toggling routine step: user_id=%s, care_id=%s, date=%s, period=%s, is_completed=%s",
        user_id,
        request.care_id,
        request.date,
        request.period,
        request.is_completed,
    )
    try:
        await upsert_routine_log(
            db=db,
            user_id=user_id,
            care_id=request.care_id,
            log_date=request.date,
            period=request.period,
            is_completed=request.is_completed,
        )
        await db.commit()
        logger.info(
            "Routine step toggled: user_id=%s, care_id=%s, date=%s, is_completed=%s",
            user_id,
            request.care_id,
            request.date,
            request.is_completed,
        )
        return {"status": "success", "message": "Статус шага обновлен"}
    except SQLAlchemyError as e:
        logger.error(
            "Database error toggling routine step for user_id=%s, care_id=%s: %s",
            user_id,
            request.care_id,
            str(e),
        )
        await db.rollback()
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Ошибка при сохранении лога: {str(e)}",
        )


async def fetch_daily_logs(
    db: AsyncSession, user_id: int, target_date: date
) -> List[DailyLogResponse]:
    """Возвращает список того, что пользователь выполнил в конкретный день"""
    logger.debug("Fetching daily logs for user_id=%s, date=%s", user_id, target_date)
    logs = await get_logs_for_date(db, user_id, target_date)
    logger.info(
        "Found %d completed log entries for user_id=%s on %s",
        len(logs),
        user_id,
        target_date,
    )
    return logs


async def fetch_routine_statistics(
    db: AsyncSession, user_id: int, start_date: date, end_date: date
) -> List[DailyStatResponse]:
    """Возвращает статистику для графиков (сколько шагов сделано в каждый день)"""
    logger.debug(
        "Fetching routine statistics for user_id=%s: %s to %s",
        user_id,
        start_date,
        end_date,
    )
    stats = await get_completed_stats_for_period(db, user_id, start_date, end_date)

    result = [
        DailyStatResponse(date=row.date, completed_count=row.completed_count)
        for row in stats
    ]
    logger.info(
        "Routine statistics fetched for user_id=%s: %d days in range",
        user_id,
        len(result),
    )
    return result


def get_product_actives(composition: str) -> set:
    found_actives = set()
    if not composition:
        return found_actives
    comp_words = normalize_composition(composition).split()
    for active_group, inci_names in ACTIVES_MAPPING.items():
        if any(fuzzy_inci_match(inci, comp_words) for inci in inci_names):
            found_actives.add(active_group)
    return found_actives


def find_conflicting_actives(product_actives: set, global_actives: set) -> set:
    """Returns the subset of global_actives that conflict with product_actives."""
    conflicting = set()
    for active in product_actives:
        for c in CONFLICTING_ACTIVES.get(active, []):
            if c in global_actives:
                conflicting.add(c)
    return conflicting


def has_conflict(product_actives: set, global_actives: set) -> bool:
    return bool(find_conflicting_actives(product_actives, global_actives))


def _names_for_conflicting_actives(
    conflicting_actives: set,
    items_with_actives: list,
) -> list:
    """Returns product names whose actives overlap with conflicting_actives."""
    names = []
    for name, actives in items_with_actives:
        if actives & conflicting_actives:
            names.append(name)
    return names


async def add_care_item(
    db: AsyncSession, user_id: int, request: AddCareItemRequest
) -> dict:
    current_items = await get_care_items_by_user(db, user_id)

    new_product = await get_product_by_id(db, request.cosmetic_id)
    if not new_product:
        raise HTTPException(status_code=404, detail="Продукт не найден")

    new_category = (
        new_product.category.category_name if new_product.category else "Обычный уход"
    )

    active_items = []
    for item in current_items:
        if request.replace_care_id and item.care_id == request.replace_care_id:
            continue
        if item.cosmetic_id and item.cosmetic_id == request.cosmetic_id:
            raise HTTPException(
                status_code=400,
                detail={
                    "code": "ALREADY_EXISTS",
                    "message": "Этот продукт уже есть в вашем уходе.",
                },
            )
        active_items.append(item)

    if len(active_items) >= 8:
        raise HTTPException(
            status_code=400,
            detail={
                "code": "REPLACE_MAX",
                "message": "Достигнут лимит в 8 средств. Выберите средство для замены.",
            },
        )

    if new_category not in MULTIPLE_CATEGORIES:
        for item in active_items:
            item_cat = ""
            if item.cosmetic and item.cosmetic.category:
                item_cat = item.cosmetic.category.category_name
            elif item.user_cosmetic and item.user_cosmetic.category:
                item_cat = item.user_cosmetic.category.category_name
            if item_cat == new_category:
                raise HTTPException(
                    status_code=400,
                    detail={
                        "code": "REPLACE_CATEGORY",
                        "message": f"В категории '{new_category}' может быть только одно средство. Выберите средство для замены.",
                    },
                )

    items_with_actives = []
    global_actives = set()
    for item in active_items:
        comp = (
            item.cosmetic.composition
            if item.cosmetic
            else (item.user_cosmetic.composition if item.user_cosmetic else None)
        )
        name = (
            item.cosmetic.product_name
            if item.cosmetic
            else (
                item.user_cosmetic.product_name
                if item.user_cosmetic
                else "Неизвестный продукт"
            )
        )
        actives = get_product_actives(comp or "")
        global_actives.update(actives)
        items_with_actives.append((name, actives))

    new_actives = get_product_actives(new_product.composition)
    conflicting = find_conflicting_actives(new_actives, global_actives)
    if conflicting:
        names = _names_for_conflicting_actives(conflicting, items_with_actives)
        names_str = ", ".join(f"«{n}»" for n in names)
        raise HTTPException(
            status_code=400,
            detail={
                "code": "CONFLICT",
                "message": f"Состав этого продукта конфликтует с: {names_str}.",
                "conflicting_products": names,
            },
        )

    if request.replace_care_id:
        await delete_care_item_by_id(db, user_id, request.replace_care_id)

    period = _determine_period_by_category(new_category)

    step_mapping = {
        "Очищение": 1,
        "Тонизирование": 2,
        "Увлажнение": 3,
        "Питание": 4,
        "Защита от солнца (SPF)": 5,
        "Уход за кожей вокруг глаз": 6,
        "Дополнительный уход": 8,
    }
    step = step_mapping.get(new_category, 7)

    await insert_care_items(
        db,
        [
            {
                "user_id": user_id,
                "step": step,
                "cosmetic_id": new_product.cosmetic_id,
                "user_cosmetic_id": None,
                "period": period,
            }
        ],
    )
    await db.commit()

    return {"status": "success", "message": "Продукт успешно добавлен в уход."}


async def add_user_cosmetic_to_care(db: AsyncSession, user_id: int, request) -> dict:
    """Добавляет собственное косметическое средство пользователя в план ухода."""
    current_items = await get_care_items_by_user(db, user_id)

    new_product = await get_user_cosmetic_for_care(
        db, user_id, request.user_cosmetic_id
    )
    if not new_product:
        raise HTTPException(status_code=404, detail="Средство не найдено")

    new_category = (
        new_product.category.category_name if new_product.category else "Обычный уход"
    )

    active_items = []
    for item in current_items:
        if request.replace_care_id and item.care_id == request.replace_care_id:
            continue
        if item.user_cosmetic_id and item.user_cosmetic_id == request.user_cosmetic_id:
            raise HTTPException(
                status_code=400,
                detail={
                    "code": "ALREADY_EXISTS",
                    "message": "Это средство уже есть в вашем уходе.",
                },
            )
        active_items.append(item)

    if len(active_items) >= 8:
        raise HTTPException(
            status_code=400,
            detail={
                "code": "REPLACE_MAX",
                "message": "Достигнут лимит в 8 средств. Выберите средство для замены.",
            },
        )

    if new_category not in MULTIPLE_CATEGORIES:
        for item in active_items:
            item_cat = ""
            if item.cosmetic and item.cosmetic.category:
                item_cat = item.cosmetic.category.category_name
            elif item.user_cosmetic and item.user_cosmetic.category:
                item_cat = item.user_cosmetic.category.category_name
            if item_cat == new_category:
                raise HTTPException(
                    status_code=400,
                    detail={
                        "code": "REPLACE_CATEGORY",
                        "message": f"В категории '{new_category}' может быть только одно средство. Выберите средство для замены.",
                    },
                )

    items_with_actives = []
    global_actives = set()
    for item in active_items:
        comp = (
            item.cosmetic.composition
            if item.cosmetic
            else (item.user_cosmetic.composition if item.user_cosmetic else None)
        )
        name = (
            item.cosmetic.product_name
            if item.cosmetic
            else (
                item.user_cosmetic.product_name
                if item.user_cosmetic
                else "Неизвестный продукт"
            )
        )
        actives = get_product_actives(comp or "")
        global_actives.update(actives)
        items_with_actives.append((name, actives))

    new_actives = get_product_actives(new_product.composition or "")
    conflicting = find_conflicting_actives(new_actives, global_actives)
    if conflicting:
        names = _names_for_conflicting_actives(conflicting, items_with_actives)
        names_str = ", ".join(f"«{n}»" for n in names)
        raise HTTPException(
            status_code=400,
            detail={
                "code": "CONFLICT",
                "message": f"Состав этого средства конфликтует с: {names_str}.",
                "conflicting_products": names,
            },
        )

    if request.replace_care_id:
        await delete_care_item_by_id(db, user_id, request.replace_care_id)

    period = _determine_period_by_category(new_category)

    step_mapping = {
        "Очищение": 1,
        "Тонизирование": 2,
        "Увлажнение": 3,
        "Питание": 4,
        "Защита от солнца (SPF)": 5,
        "Уход за кожей вокруг глаз": 6,
        "Дополнительный уход": 8,
    }
    step = step_mapping.get(new_category, 7)

    await insert_care_items(
        db,
        [
            {
                "user_id": user_id,
                "step": step,
                "cosmetic_id": None,
                "user_cosmetic_id": new_product.user_cosmetic_id,
                "period": period,
            }
        ],
    )
    await db.commit()

    return {"status": "success", "message": "Средство успешно добавлено в уход."}
