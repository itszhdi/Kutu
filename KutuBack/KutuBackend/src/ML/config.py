import os
from pathlib import Path

# Базовая директория для ML моделей
BASE_DIR = Path(__file__).resolve().parent.parent.parent
WEIGHTS_DIR = BASE_DIR / "ml_weights"

# Константы классов
SKIN_TYPE_CLASSES = ["dry", "normal", "oily"]
SKIN_ISSUE_CLASSES = ["acne", "bags", "redness", "wrinkles", "spots", "scar"]

SKIN_TYPE_MODEL_PATH = WEIGHTS_DIR / "skin_type_model.pth"
SKIN_ISSUES_MODEL_PATH = WEIGHTS_DIR / "skin_issues_model.pth"
ISSUES_MODEL_GDRIVE_ID = "1nTD8XKwUwgSKZXMH3Al_rU8YO-wcE1FO"
