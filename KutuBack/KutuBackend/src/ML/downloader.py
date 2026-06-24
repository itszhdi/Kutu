import os
import gdown
from src.ML.config import WEIGHTS_DIR, SKIN_ISSUES_MODEL_PATH, ISSUES_MODEL_GDRIVE_ID


def download_from_gdrive(file_id: str, output_path: str):
    url = f"https://drive.google.com/uc?id={file_id}"
    print(f"Downloading ML model to {output_path}...")
    gdown.download(url, output_path, quiet=False)


def ensure_models_exist():
    """Проверяет наличие папки и скачивает модели, если их нет"""
    WEIGHTS_DIR.mkdir(parents=True, exist_ok=True)

    if not SKIN_ISSUES_MODEL_PATH.exists():
        download_from_gdrive(ISSUES_MODEL_GDRIVE_ID, str(SKIN_ISSUES_MODEL_PATH))
