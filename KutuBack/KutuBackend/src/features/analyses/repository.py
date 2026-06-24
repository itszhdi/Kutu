import logging
from datetime import date
from typing import List, Optional
import json
from sqlalchemy.orm import selectinload
from src.entities import Progress
from src.entities.analyses import Analyse
from src.entities.brands import Brand
from src.entities.care import Care
from src.entities.skin_type import AnalyseSkinAssociation, SkinType
from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy import select, desc, delete, Sequence, func

logger = logging.getLogger(__name__)


async def get_analyses_history_repo(
    db: AsyncSession, user_id: int
) -> Sequence[Analyse]:
    """
    Получает все анализы пользователя с предзагрузкой типов кожи,
    отсортированные от новых к старым.
    """
    logger.debug("Fetching analyses history for user_id=%s", user_id)
    try:
        stmt = (
            select(Analyse)
            .where(Analyse.user_id == user_id)
            .options(selectinload(Analyse.skin_conditions))
            .order_by(Analyse.created_at.desc())
        )
        result = await db.execute(stmt)
        rows = result.scalars().all()
        logger.debug("Found %d analyses for user_id=%s", len(rows), user_id)
        return rows
    except SQLAlchemyError as e:
        logger.error(
            "Database error fetching analyses history for user_id=%s: %s",
            user_id,
            str(e),
        )
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_user_care_with_cosmetics_repo(
    db: AsyncSession, user_id: int
) -> Sequence[Care]:
    """
    Fetches all care items for the user with cosmetics eager-loaded,
    ordered by start_usage ascending so we can filter by analyse date.
    """
    logger.debug("Fetching care items with cosmetics for user_id=%s", user_id)
    try:
        stmt = (
            select(Care)
            .where(Care.user_id == user_id)
            .options(selectinload(Care.cosmetic), selectinload(Care.user_cosmetic))
            .order_by(Care.start_usage.asc())
        )
        result = await db.execute(stmt)
        rows = result.scalars().all()
        logger.debug("Found %d care items for user_id=%s", len(rows), user_id)
        return rows
    except SQLAlchemyError as e:
        logger.error(
            "Database error fetching care items for user_id=%s: %s", user_id, str(e)
        )
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_latest_analyse_raw(db: AsyncSession, user_id: int) -> Optional[Analyse]:
    """Вспомогательная функция для получения последнего анализа без выброса исключений"""
    logger.debug("Fetching latest raw analyse for user_id=%s", user_id)
    stmt = (
        select(Analyse)
        .where(Analyse.user_id == user_id)
        .order_by(Analyse.analyse_id.desc())
        .limit(1)
    )
    result = await db.execute(stmt)
    analyse = result.scalar_one_or_none()
    if analyse is None:
        logger.debug("No existing analyse found for user_id=%s", user_id)
    return analyse


async def save_skin_analysis_result(
    db: AsyncSession,
    user_id: int,
    analysis_json_str: str,
):
    """
    Сохраняет результат ML-анализа в существующую строку анализа (созданную при выборе типа кожи).
    Если такой строки нет — создаёт новую (fallback для случая, когда тип кожи не был выбран).
    """
    logger.debug("Saving skin analysis result for user_id=%s", user_id)
    try:
        data = json.loads(analysis_json_str)
        overall_score = data.get("overall_score", 0)
        skin_type = data.get("skin_type", "Unknown")

        # Find the pending analyse row created during skin-type selection (blip_caption is empty)
        stmt = (
            select(Analyse)
            .where(Analyse.user_id == user_id, Analyse.blip_caption == "")
            .order_by(Analyse.analyse_id.desc())
            .limit(1)
        )
        result = await db.execute(stmt)
        pending = result.scalar_one_or_none()

        if pending:
            logger.debug(
                "Found pending analyse_id=%s for user_id=%s, updating with ML results",
                pending.analyse_id,
                user_id,
            )
            pending.blip_caption = analysis_json_str
            target_analyse = pending
        else:
            logger.debug(
                "No pending analyse found for user_id=%s, creating fallback analyse row",
                user_id,
            )
            prev_analyse = await get_latest_analyse_raw(db, user_id)
            new_analyse = Analyse(
                user_id=user_id,
                blip_caption=analysis_json_str,
                characteristics=prev_analyse.characteristics if prev_analyse else None,
                user_comment=prev_analyse.user_comment if prev_analyse else None,
            )
            db.add(new_analyse)
            target_analyse = new_analyse

        new_progress = Progress(
            user_id=user_id,
            mark=overall_score,
        )
        db.add(new_progress)

        await db.commit()
        await db.refresh(target_analyse)

        logger.info(
            "Skin analysis result saved for user_id=%s: analyse_id=%s, overall_score=%d, skin_type=%s",
            user_id,
            target_analyse.analyse_id,
            overall_score,
            skin_type,
        )
        return target_analyse

    except Exception as e:
        logger.error(
            "Error saving skin analysis result for user_id=%s: %s", user_id, str(e)
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error saving analysis and progress: {str(e)}"
        )


async def get_user_analyse(db: AsyncSession, user_id: int):
    """
    Анализ пользователя с БД
    """
    logger.debug("Fetching latest analyse for user_id=%s", user_id)
    try:
        analyse_stmt = await db.execute(
            select(Analyse)
            .where(Analyse.user_id == user_id)
            .order_by(Analyse.analyse_id.desc())
            .limit(1)
        )
        analyse = analyse_stmt.scalar_one_or_none()

        if not analyse:
            logger.info("No analyse found for user_id=%s", user_id)
            raise HTTPException(
                status_code=404, detail=f"Analyse for user - {user_id} not found"
            )

        logger.debug(
            "Latest analyse found for user_id=%s: analyse_id=%s",
            user_id,
            analyse.analyse_id,
        )
        return analyse

    except SQLAlchemyError as e:
        logger.error(
            "Database error fetching analyse for user_id=%s: %s", user_id, str(e)
        )
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")
    except HTTPException as e:
        raise e
    except Exception as e:
        logger.error(
            "Unexpected error fetching analyse for user_id=%s: %s", user_id, str(e)
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error getting user analyse: {str(e)}"
        )


async def get_user_preferred_brands(db: AsyncSession, preferred_brand_ids):
    """
    Бренды использованные пользователем
    """
    logger.debug("Fetching preferred brands for %d brand IDs", len(preferred_brand_ids))
    try:
        stmt_brands = await db.execute(
            select(Brand.brand_name).where(Brand.brand_id.in_(preferred_brand_ids))
        )

        brand_names = stmt_brands.scalars().all()
        logger.debug("Found %d preferred brand names", len(brand_names))
        return brand_names

    except SQLAlchemyError as e:
        logger.error("Database error fetching preferred brands: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_all_skin_types_repo(db: AsyncSession):
    logger.debug("Fetching all skin types from DB")
    result = await db.execute(select(SkinType))
    skin_types = result.scalars().all()
    logger.debug("Fetched %d skin types", len(skin_types))
    return skin_types


async def get_skin_type_by_name(db: AsyncSession, skin_name: str) -> SkinType | None:
    logger.debug("Fetching skin type by name=%s", skin_name)
    stmt = await db.execute(select(SkinType).where(SkinType.skin_name == skin_name))
    skin_type = stmt.scalar_one_or_none()
    if skin_type is None:
        logger.debug("Skin type not found: name=%s", skin_name)
    return skin_type


async def clear_user_skin_associations(db: AsyncSession, analyse_id: int):
    logger.debug("Clearing skin associations for analyse_id=%s", analyse_id)
    try:
        await db.execute(
            delete(AnalyseSkinAssociation).where(
                AnalyseSkinAssociation.analyse_id == analyse_id
            )
        )
    except SQLAlchemyError as e:
        logger.error(
            "Database error clearing skin associations for analyse_id=%s: %s",
            analyse_id,
            str(e),
        )
        raise e


async def create_analyse_with_skins(
    db: AsyncSession, user_id: int, skin_names: list[str]
) -> Analyse:
    """
    Создает анализ при ручном выборе типов кожи, наследуя комментарии и аллергии.
    """
    logger.debug(
        "Creating analyse with skin types for user_id=%s: skin_names=%s",
        user_id,
        skin_names,
    )
    try:
        prev_analyse = await get_latest_analyse_raw(db, user_id)

        inherited_characteristics = None
        inherited_comment = None

        if prev_analyse:
            inherited_characteristics = prev_analyse.characteristics
            inherited_comment = prev_analyse.user_comment

        new_analyse = Analyse(
            user_id=user_id,
            blip_caption="",
            characteristics=inherited_characteristics,
            user_comment=inherited_comment,
        )
        db.add(new_analyse)
        await db.flush()

        matched_count = 0
        for skin_name in skin_names:
            skin_type = await get_skin_type_by_name(db, skin_name)
            if skin_type:
                db.add(
                    AnalyseSkinAssociation(
                        analyse_id=new_analyse.analyse_id, skin_id=skin_type.skin_id
                    )
                )
                matched_count += 1
            else:
                logger.info(
                    "Skin type not found for name=%s, skipping for analyse_id=%s",
                    skin_name,
                    new_analyse.analyse_id,
                )

        await db.commit()
        await db.refresh(new_analyse)

        logger.info(
            "Analyse created for user_id=%s: analyse_id=%s, skin_types_matched=%d/%d",
            user_id,
            new_analyse.analyse_id,
            matched_count,
            len(skin_names),
        )
        return new_analyse

    except SQLAlchemyError as e:
        logger.error(
            "Database error creating analyse for user_id=%s: %s", user_id, str(e)
        )
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def add_user_skin_association(
    db: AsyncSession, analyse_id: int, skin_names: list[str]
):
    logger.debug(
        "Updating skin associations for analyse_id=%s: skin_names=%s",
        analyse_id,
        skin_names,
    )
    try:
        await clear_user_skin_associations(db, analyse_id)

        if not skin_names:
            await db.commit()
            logger.debug(
                "No skin names provided for analyse_id=%s, associations cleared",
                analyse_id,
            )
            return

        matched_count = 0
        for skin_name in skin_names:
            skin_type = await get_skin_type_by_name(db, skin_name)

            if skin_type:
                new_association = AnalyseSkinAssociation(
                    analyse_id=analyse_id, skin_id=skin_type.skin_id
                )
                db.add(new_association)
                matched_count += 1
            else:
                logger.info(
                    "Skin type not found for name=%s during association update for analyse_id=%s",
                    skin_name,
                    analyse_id,
                )

        await db.commit()
        logger.info(
            "Skin associations updated for analyse_id=%s: matched=%d/%d",
            analyse_id,
            matched_count,
            len(skin_names),
        )

    except SQLAlchemyError as e:
        logger.error(
            "Database error updating skin associations for analyse_id=%s: %s",
            analyse_id,
            str(e),
        )
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def update_analyse_details(
    db: AsyncSession,
    analyse_id: int,
    characteristics: Optional[dict],
    user_comment: Optional[str],
):
    logger.debug(
        "Updating analyse details for analyse_id=%s: has_characteristics=%s, has_comment=%s",
        analyse_id,
        characteristics is not None,
        user_comment is not None,
    )
    try:
        stmt = select(Analyse).where(Analyse.analyse_id == analyse_id)
        result = await db.execute(stmt)
        analyse = result.scalar_one_or_none()

        if not analyse:
            logger.info("Analyse not found for analyse_id=%s", analyse_id)
            raise HTTPException(status_code=404, detail="Analyse not found")

        if characteristics is not None:
            existing = analyse.characteristics or {}
            existing.update(characteristics)
            analyse.characteristics = existing

        if user_comment is not None:
            analyse.user_comment = user_comment

        await db.commit()
        await db.refresh(analyse)

        logger.info("Analyse details updated for analyse_id=%s", analyse_id)
        return analyse

    except HTTPException:
        raise
    except Exception as e:
        logger.error(
            "Error updating analyse details for analyse_id=%s: %s", analyse_id, str(e)
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error updating analyse details: {str(e)}"
        )


async def get_user_skin_types(db: AsyncSession, analyse_id: int) -> List[SkinType]:
    """
    Получение списка типов кожи, связанных с конкретным анализом.
    """
    logger.debug("Fetching skin types for analyse_id=%s", analyse_id)
    try:
        stmt = (
            select(SkinType)
            .join(AnalyseSkinAssociation)
            .where(AnalyseSkinAssociation.analyse_id == analyse_id)
        )
        result = await db.execute(stmt)
        skin_types = result.scalars().all()
        logger.debug(
            "Found %d skin types for analyse_id=%s", len(skin_types), analyse_id
        )
        return skin_types
    except SQLAlchemyError as e:
        logger.error(
            "Database error fetching skin types for analyse_id=%s: %s",
            analyse_id,
            str(e),
        )
        raise HTTPException(
            status_code=500, detail=f"Database error getting skin types: {str(e)}"
        )


async def upsert_today_progress(
    db: AsyncSession, user_id: int, final_score: int
) -> Progress:
    """
    Создает или обновляет запись Progress пользователя за текущий день.
    """
    logger.debug("Upserting today's progress for user_id=%s", user_id)

    try:
        stmt = select(Progress).where(
            Progress.user_id == user_id, func.date(Progress.time) == date.today()
        )
        today_progress = (await db.execute(stmt)).scalar_one_or_none()

        if today_progress:
            today_progress.mark = final_score
            logger.info(
                "Updated today's progress for user_id=%s to %d", user_id, final_score
            )
            target_progress = today_progress
        else:
            new_progress = Progress(user_id=user_id, mark=final_score)
            db.add(new_progress)
            logger.info(
                "Created new progress for user_id=%s with score %d",
                user_id,
                final_score,
            )
            target_progress = new_progress

        await db.commit()
        await db.refresh(target_progress)
        return target_progress

    except Exception as e:
        await db.rollback()
        logger.error("Error saving weekly progress to DB: %s", str(e))
        raise HTTPException(status_code=500, detail="Ошибка при сохранении прогресса")
