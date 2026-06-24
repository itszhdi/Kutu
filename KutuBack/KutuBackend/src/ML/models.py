import torch.nn as nn
from torchvision import models


class SkinClassificationModel(nn.Module):
    """
    Обертка над предобученными моделями
    """

    def __init__(self, num_classes, model_name="resnet18", use_pretrained=False):
        super(SkinClassificationModel, self).__init__()

        if model_name == "resnet18":
            self.base_model = models.resnet18(weights=None)
            num_ftrs = self.base_model.fc.in_features
        elif model_name == "resnet50":
            self.base_model = models.resnet50(weights=None)
            num_ftrs = self.base_model.fc.in_features
        elif model_name == "efficientnet_b0":
            self.base_model = models.efficientnet_b0(weights=None)
            num_ftrs = self.base_model.classifier[1].in_features
        else:
            raise ValueError(f"Unsupported model name: {model_name}")

        # Заменяем последний слой под количество классов
        if model_name.startswith("resnet"):
            self.base_model.fc = nn.Sequential(
                nn.Dropout(0.5), nn.Linear(num_ftrs, num_classes)
            )
        elif model_name.startswith("efficientnet"):
            self.base_model.classifier = nn.Sequential(
                nn.Dropout(0.5), nn.Linear(num_ftrs, num_classes)
            )

    def forward(self, x):
        return self.base_model(x)
