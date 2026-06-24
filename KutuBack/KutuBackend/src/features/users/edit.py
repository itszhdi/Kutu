import threading
import numpy as np
from PIL import Image, ImageEnhance
import io
import mediapipe as mp

_thread_local = threading.local()


def get_face_mesh():
    """
    Ленивая инициализация FaceMesh.
    Создает объект только 1 раз для каждого потока (worker-а) FastAPI.
    """
    if not hasattr(_thread_local, "face_mesh"):
        _thread_local.face_mesh = mp.solutions.face_mesh.FaceMesh(
            static_image_mode=True,
            max_num_faces=1,
            refine_landmarks=True,
            min_detection_confidence=0.8,
            min_tracking_confidence=0.8,
        )
    return _thread_local.face_mesh


def process_face_image(file_content: bytes) -> bytes:
    try:
        # Загрузка изображения
        image = Image.open(io.BytesIO(file_content))

        rgb_image = image.convert("RGB") if image.mode != "RGB" else image

        bbox = get_face_bbox_with_landmarks(np.array(rgb_image))

        if bbox is not None:
            cropped_face = image.crop(bbox)

            # Улучшение для анализа кожи
            enhanced = enhance_for_skin_analysis(cropped_face)
        else:
            print("Лицо не обнаружено")
            return file_content

        output = io.BytesIO()
        enhanced.save(
            output,
            format="PNG",
            optimize=True,
            compress_level=6,
        )
        return output.getvalue()

    except Exception as e:
        print(f"Error in process_face_image: {e}")
        return file_content


def get_face_bbox_with_landmarks(image_array):
    try:
        face_mesh = get_face_mesh()

        results = face_mesh.process(image_array)

        if not results.multi_face_landmarks:
            return None

        face_landmarks = results.multi_face_landmarks[0]
        h, w = image_array.shape[:2]

        landmarks = [
            (int(landmark.x * w), int(landmark.y * h))
            for landmark in face_landmarks.landmark
        ]

        face_contour_indices = [
            172,
            136,
            150,
            149,
            176,
            148,
            152,
            377,
            400,
            378,
            379,
            365,
            397,
            288,
            361,
            323,
            10,
            151,
            9,
            8,
            107,
            67,
            69,
            104,
            68,
            71,
            139,
            34,
            227,
            137,
            177,
            215,
            138,
            135,
            169,
            170,
            140,
            171,
            175,
        ]

        contour_points = [
            landmarks[i] for i in face_contour_indices if i < len(landmarks)
        ]
        if not contour_points:
            contour_points = landmarks

        x_coords = [point[0] for point in contour_points]
        y_coords = [point[1] for point in contour_points]

        margin_x, margin_y = 10, 15

        x1 = max(0, min(x_coords) - margin_x)
        y1 = max(0, min(y_coords) - margin_y)
        x2 = min(w, max(x_coords) + margin_x)
        y2 = min(h, max(y_coords) + margin_y)

        crop_w, crop_h = x2 - x1, y2 - y1
        max_side = max(crop_w, crop_h)

        center_x = x1 + crop_w // 2
        center_y = y1 + crop_h // 2

        new_x1 = max(0, center_x - max_side // 2)
        new_y1 = max(0, center_y - max_side // 2)
        new_x2 = min(w, new_x1 + max_side)
        new_y2 = min(h, new_y1 + max_side)

        if new_x2 <= new_x1 or new_y2 <= new_y1:
            return None

        return (new_x1, new_y1, new_x2, new_y2)

    except Exception as e:
        print(f"Landmark detection error: {e}")
        return None


def get_optimal_brightness(image):
    img_rgb = image.convert("RGB") if image.mode != "RGB" else image
    img_array = np.array(img_rgb)
    mean_brightness = np.mean(img_array)

    if mean_brightness < 70:
        return 1.3
    elif mean_brightness < 100:
        return 1.2
    elif mean_brightness < 130:
        return 1.1
    elif mean_brightness > 210:
        return 0.8
    elif mean_brightness > 180:
        return 0.9
    elif mean_brightness > 150:
        return 0.95
    else:
        return 1.0


def enhance_for_skin_analysis(image):
    original_width, original_height = image.size

    if max(original_width, original_height) < 400:
        scale_factor = 400 / max(original_width, original_height)
        temp_width = int(original_width * scale_factor)
        temp_height = int(original_height * scale_factor)
        enhanced = image.resize((temp_width, temp_height), Image.LANCZOS)
    else:
        enhanced = image.copy()

    brightness_factor = get_optimal_brightness(enhanced)
    if brightness_factor != 1.0:
        enhanced = ImageEnhance.Brightness(enhanced).enhance(brightness_factor)

    return enhanced
