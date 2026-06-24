import torch
import numpy as np
from torchvision import transforms
from PIL import Image

from src.ML.config import (
    SKIN_TYPE_CLASSES,
    SKIN_ISSUE_CLASSES,
    SKIN_TYPE_MODEL_PATH,
    SKIN_ISSUES_MODEL_PATH,
)
from src.ML.models import SkinClassificationModel
from src.ML.downloader import ensure_models_exist

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
skin_type_model = None
skin_issues_model = None

# Age relevance: issues that are unlikely/irrelevant at certain ages
AGE_IRRELEVANT_ISSUES = {
    "wrinkles": 30,
}

# Age-based probability multipliers for issues that ARE shown
AGE_MULTIPLIERS = {
    "wrinkles": lambda age: 0.0 if age < 30 else min(1.0, (age - 30) / 25),
    "bags": lambda age: max(0.3, min(1.0, (age - 18) / 20)),
    "acne": lambda age: max(0.6, min(1.2, 1.4 - (age - 25) * 0.02)) if age > 25 else 1.0,
    "spots": lambda age: max(0.7, min(1.0, (age - 20) / 15)) if age > 20 else 0.7,
}

# Skin strength groups — derived from the ABSENCE of related issues.
# Each group maps to a meaningful skin quality.
STRENGTH_GROUPS = {
    "Even tone": ["redness", "spots"],
    "Clear skin": ["acne"],
    "Smooth texture": ["scar"],
    "Youthful skin": ["wrinkles", "bags"],
    "Hydrated skin": [],  # derived from skin_type, not issues
}


def load_ml_models():
    """Загружает модели в память. Вызывать при старте FastAPI сервера."""
    global skin_type_model, skin_issues_model
    ensure_models_exist()

    print(f"Loading ML models on device: {device}")

    skin_type_model = SkinClassificationModel(
        num_classes=len(SKIN_TYPE_CLASSES), model_name="efficientnet_b0"
    )
    if SKIN_TYPE_MODEL_PATH.exists():
        skin_type_model.load_state_dict(
            torch.load(SKIN_TYPE_MODEL_PATH, map_location=device)
        )
    skin_type_model.to(device)
    skin_type_model.eval()

    skin_issues_model = SkinClassificationModel(
        num_classes=len(SKIN_ISSUE_CLASSES), model_name="resnet50"
    )
    if SKIN_ISSUES_MODEL_PATH.exists():
        skin_issues_model.load_state_dict(
            torch.load(SKIN_ISSUES_MODEL_PATH, map_location=device)
        )
    skin_issues_model.to(device)
    skin_issues_model.eval()

    print("ML models loaded successfully!")


def _build_tta_transforms():
    """Test-Time Augmentation: multiple transforms for more stable predictions."""
    normalize = transforms.Normalize(
        mean=[0.485, 0.456, 0.406], std=[0.229, 0.224, 0.225]
    )
    return [
        transforms.Compose([
            transforms.Resize((224, 224)),
            transforms.ToTensor(),
            normalize,
        ]),
        transforms.Compose([
            transforms.Resize((224, 224)),
            transforms.RandomHorizontalFlip(p=1.0),
            transforms.ToTensor(),
            normalize,
        ]),
        transforms.Compose([
            transforms.Resize((256, 256)),
            transforms.CenterCrop(224),
            transforms.ToTensor(),
            normalize,
        ]),
    ]


def analyze_image_sync(image_path: str, user_age: int = None) -> dict:
    if skin_type_model is None or skin_issues_model is None:
        raise RuntimeError("ML Models are not loaded.")

    image = Image.open(image_path).convert("RGB")
    tta_transforms = _build_tta_transforms()

    all_type_logits = []
    all_issue_logits = []

    with torch.no_grad():
        for t in tta_transforms:
            input_tensor = t(image).unsqueeze(0).to(device)
            all_type_logits.append(skin_type_model(input_tensor))
            all_issue_logits.append(skin_issues_model(input_tensor))

    avg_type_logits = torch.stack(all_type_logits).mean(dim=0)
    avg_issue_logits = torch.stack(all_issue_logits).mean(dim=0)

    # Skin type — softmax (multi-class)
    type_probs = torch.nn.functional.softmax(avg_type_logits, dim=1)[0]
    predicted_skin_type = SKIN_TYPE_CLASSES[torch.argmax(type_probs).item()]

    # Issues — softmax (model was trained with CrossEntropyLoss, not BCE)
    issue_probs = torch.nn.functional.softmax(avg_issue_logits, dim=1)[0]
    issue_probs_np = issue_probs.cpu().numpy()

    # Build per-issue probabilities with age adjustment
    issues_result = {}
    age_relevant = {}

    for idx, issue_name in enumerate(SKIN_ISSUE_CLASSES):
        prob = float(issue_probs_np[idx])

        # Age-based multiplier
        if user_age is not None:
            multiplier_fn = AGE_MULTIPLIERS.get(issue_name.lower())
            if multiplier_fn:
                prob *= multiplier_fn(user_age)

        # Age relevance flag
        min_age = AGE_IRRELEVANT_ISSUES.get(issue_name.lower())
        is_relevant = True
        if min_age is not None and user_age is not None and user_age < min_age:
            is_relevant = False

        issues_result[issue_name] = round(max(0.0, min(1.0, prob)), 4)
        age_relevant[issue_name] = is_relevant

    return {
        "skin_type": predicted_skin_type,
        "issues_probabilities": issues_result,
        "age_relevant": age_relevant,
    }
