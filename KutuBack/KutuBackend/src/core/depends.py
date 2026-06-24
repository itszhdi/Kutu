from contextlib import asynccontextmanager
from fastapi import FastAPI

from src.ML.inference import load_ml_models
from src.ML.ml_engine import initialize_tf_idf_model

from src.database.core import AsyncSessionLocal
from src.features.cosmetics.repository import get_cosmetics_data_from_db


@asynccontextmanager
async def lifespan_manager(app: FastAPI):
    """
    Контекстный менеджер для управления жизненным циклом приложения.
    """
    load_ml_models()

    async with AsyncSessionLocal() as session:
        df_cosmetics = await get_cosmetics_data_from_db(session)
        initialize_tf_idf_model(df_cosmetics)

    yield
