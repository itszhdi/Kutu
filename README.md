# Kutu — AI-Powered Skincare App

> **Kutu** is a cross-platform mobile application for personalized skincare product selection and effectiveness tracking, powered by a hybrid CNN + Vision-Language Model pipeline.

---

## Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [AI Pipeline](#ai-pipeline)
- [Recommendation Algorithm](#recommendation-algorithm)
- [Database](#database)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Privacy & Security](#privacy--security)
- [Roadmap](#roadmap)

---

## Overview

Up to **63% of cosmetics buyers** purchase products that don't match their actual skin needs (Cosmetics Business, 2024). Existing solutions — influencer advice, in-store consultations, brand-specific apps — are either subjective or commercially biased.

**Kutu** solves this by providing:

- An **objective AI-driven skin analysis** via selfie photo
- **INCI ingredient parsing** and allergen filtering
- An **ingredient incompatibility graph** (e.g. Retinol ↔ AHA/BHA conflicts)
- A **personalized 7-step skincare routine** across all price tiers and brands
- **Long-term progress tracking** with routine logging

---

## Key Features

### For Users (Mobile App)
-  **Skin Analysis** — take a selfie and get an instant AI diagnosis: skin type, detected problems (acne, wrinkles, redness, pigmentation, scars, bags), hydration level, pore visibility
-  **Personalized Routine** — 7-step care plan (cleanse → tone → hydrate → nourish → SPF → eye care → extras), tailored to your skin profile
-  **Allergen Filtering** — enter your known allergens in free text; the system maps them to 30+ INCI names and excludes unsafe products
-  **Routine Journal** — log morning and evening steps, track completion streaks
-  **Progress Tracking** — visualize skin improvement over time linked to specific products
-  **Product Catalog** — browse products with "Where to Buy" links to marketplaces
-  **Favorites & Reviews** — save products, leave reviews with photos
-  **Educational Articles** — skincare knowledge base in three languages (RU / EN / KK)

### For Administrators (Web Panel)
- Full catalog management (products, brands, categories, types)
- User management and analytics dashboard
- Article publishing and legal document management

---

## Tech Stack

| Layer | Technology | Purpose |
|---|---|---|
| Mobile Client | Flutter 3 (Dart) | iOS + Android from a single codebase |
| Web Admin | React 19 + TypeScript + Vite + MUI | Admin panel SPA |
| Backend API | FastAPI 0.115 (Python 3.12) | Async REST API, auto OpenAPI docs |
| Database | PostgreSQL 17 | Main data store, JSONB for ML results |
| ORM | SQLAlchemy 2.0 + Alembic | Models and migrations |
| Object Storage | MinIO (S3-compatible) | Photo storage |
| ML Framework | PyTorch 2.x | CNN model inference |
| Vision-Language | Gemini Flash 2.5 (Google) | VLM validation layer |
| Auth | JWT (python-jose) + bcrypt | Secure authentication |
| HTTP Client | Dio (Flutter), Axios (React) | API integration |

---

## Architecture

The system follows a **4-layer client-server architecture**:

```
┌─────────────────────────────────────────────────────────┐
│  CLIENT LAYER                                           │
│  Flutter App (iOS / Android)   React Admin Panel (Web) │
└────────────────────┬────────────────────────────────────┘
                     │ HTTPS / JWT
┌────────────────────▼────────────────────────────────────┐
│  API LAYER                                              │
│  FastAPI — auth · users · analysis · catalog ·          │
│            recommendations · care · admin               │
└──────────┬──────────────────────┬───────────────────────┘
           │                      │
┌──────────▼──────┐    ┌──────────▼──────────────────────┐
│  AI / ML        │    │  DATA LAYER                      │
│  PyTorch CNN    │    │  PostgreSQL 17 (23 tables)       │
│  Gemini VLM     │    │  MinIO (photo storage)           │
└─────────────────┘    └──────────────────────────────────┘
```

**Relationships:**
- `1:1` — User ↔ Tokens
- `1:M` — User → Analyses, User → Recommendations, User → Progress
- `M:M` — Cosmetics ↔ SkinTypes, Analyses ↔ SkinTypes (via junction tables)

---

## AI Pipeline

Skin analysis runs through a **two-stage hybrid pipeline**:

```
Selfie → Preprocessing → CNN (ResNet-18) → [confidence ≥ 0.75?]
                                                    │
                              YES ─────────────────►│
                                                    ▼
                              NO → Gemini Flash 2.5 ──► Final JSON Result
```

### Stage 1 — CNN (ResNet-18)

- **Architecture:** ResNet-18 pretrained on ImageNet, classification head replaced with `Dropout(0.5) → Linear(num_features, num_classes)`
- **Training:** Transfer learning — head-only for 20 epochs, then fine-tuning last 2 residual blocks for 10 epochs
- **Optimizer:** AdamW (`lr=1e-4`, `weight_decay=1e-4`) + CosineAnnealingLR
- **Loss:** Weighted CrossEntropy (inverse-frequency class weights for imbalance)
- **Input:** 224×224 px, ImageNet normalization
- **Augmentation:** RandomHorizontalFlip, RandomRotation(15°), ColorJitter, RandomResizedCrop

**Model performance:**

| Task | Accuracy | Macro F1 |
|---|---|---|
| Skin type (3 classes: dry / normal / oily) | 88.65% | 0.87 |
| Skin problems (6 classes) | 91.35% | 0.85 |
| Hard pairs with VLM validation | **92.4%** | — |

**Per-class metrics (skin problems):**

| Class | Precision | Recall | F1 |
|---|---|---|---|
| acne | 0.86 | 0.82 | 0.84 |
| bags | 0.83 | 0.79 | 0.81 |
| redness | 0.81 | 0.78 | 0.79 |
| wrinkles | 0.97 | 0.97 | 0.97 |
| pigmentation/spots | 0.88 | 0.87 | 0.87 |
| scars | 0.82 | 0.76 | 0.79 |

### Stage 2 — Gemini Flash 2.5 (VLM)

Triggered when CNN confidence < **0.75** or prediction falls into a known **hard pair** (acne ↔ redness, scars ↔ pigmentation):

- Sends image + CNN top-3 candidates + structured dermatology prompt
- Returns corrected classification + natural-language skin observations
- Activated in only **12–15% of requests** → cost ~$0.00025 per analysis
- **Requires Vertex AI Paid Tier** in production (Free Tier data may be used for model training by Google — GDPR risk)

---

## Recommendation Algorithm

After analysis, a **6-stage scoring pipeline** selects products for each care step:

1. **Hard filters** (score penalty −5000): allergen match in INCI composition (fuzzy matching via `rapidfuzz`, threshold 0.85), age restriction exceeded
2. **Skin type score**: +40 match / −15 mismatch / +5 universal
3. **Problem score**: `+20 × multiplier` if problem mentioned in product description; `+15 × multiplier` if composition contains clinically proven actives; `multiplier = 0.5 + severity / 75`
4. **VLM parameter bonuses**: hydration boost (+15 × (1 − hydration_level) for HA/glycerin/squalane), pore boost (+10 × pore_visibility for niacinamide/salicylic/zinc)
5. **Gender booster**: women with acne/redness → ×1.3 weight for niacinamide, salicylic acid, centella (hormonal cycle); men → ×1.3 for aloe, panthenol, allantoin (shaving irritation)
6. **Ingredient incompatibility graph** check:

| Active | Conflicts with |
|---|---|
| Retinol | AHA, BHA, Vitamin C |
| AHA / BHA | Retinol, Vitamin C, Peptides |
| Vitamin C | Retinol, AHA, BHA, Peptides |
| Peptides | AHA, BHA, Vitamin C |
| Niacinamide | ✅ Compatible with all |

**Diversity selection:** 3-pass algorithm ensuring representation across low / mid / high price tiers and different brands (up to 5 products per care step).

---

## Database

PostgreSQL 17 schema with **23 tables** grouped by domain:

| Group | Tables |
|---|---|
| Users & Auth | `users`, `tokens`, `admin` |
| Product Catalog | `cosmetics`, `brands`, `categories`, `types`, `skin_types`, `cosmetic_skin_association`, `where_to_buy` |
| User Activity | `likes`, `reviews`, `user_activities` |
| AI Analysis | `analyses`, `analyse_skin_association`, `recommendations` |
| Care & Tracking | `care`, `routine_logs`, `progress`, `user_cosmetics` |
| Content & System | `articles`, `legal_policies`, `shop_sync` |

Key design decisions:
- **JSONB** fields for ML results (skin characteristics, VLM observations, cosmetic experience)
- **GIN indexes** on `pg_trgm` for fuzzy INCI composition search
- **ON DELETE CASCADE** foreign keys for data integrity
- All text-heavy tables support **3 languages** (RU / EN / KK)
- 3NF normalization throughout

---

## Getting Started

### Prerequisites

- Flutter SDK 3.38+
- Python 3.12+
- PostgreSQL 17
- Node.js 20+ (for admin panel)
- Docker & Docker Compose (recommended)

### Backend

```bash
# Clone the repository
git clone https://github.com/your-username/kutu-backend.git
cd kutu-backend

# Create virtual environment
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Set environment variables
cp .env.example .env
# Fill in: DATABASE_URL, SECRET_KEY, GEMINI_API_KEY, MINIO_* credentials

# Run migrations
alembic upgrade head

# Start server
uvicorn app.main:app --reload
```

API docs available at `http://localhost:8000/docs`

### Mobile App

```bash
cd kutu-mobile
flutter pub get
flutter run
```

### Admin Panel

```bash
cd kutu-admin
npm install
npm run dev
```

### Docker (full stack)

```bash
docker compose up --build
```

---

## Project Structure

```
kutu/
├── kutu-backend/          # FastAPI server
│   ├── app/
│   │   ├── api/           # Route modules (auth, analysis, catalog, ...)
│   │   ├── core/          # Settings, security, recommendation engine
│   │   ├── models/        # SQLAlchemy ORM models
│   │   ├── schemas/       # Pydantic v2 schemas
│   │   └── ml/            # CNN model + Gemini client
│   ├── alembic/           # DB migrations
│   └── tests/             # pytest unit & integration tests
│
├── kutu-mobile/           # Flutter app
│   ├── lib/
│   │   ├── features/      # Screens by feature (auth, analysis, routine, ...)
│   │   ├── data/          # Repositories, API clients
│   │   └── core/          # Theme, routing, DI
│   └── test/
│
└── kutu-admin/            # React admin panel
    ├── src/
    │   ├── pages/         # Catalog, users, analytics, articles
    │   ├── components/
    │   └── api/
    └── tests/
```

---

## Privacy & Security

- **Passwords** hashed with bcrypt (`rounds=12`)
- **Authentication** via JWT access tokens (15 min) + refresh tokens (7 days), stored in Flutter Secure Storage (Keychain / Keystore)
- **Photos** stored encrypted in MinIO; automatic deletion after 90 days
- **Gemini API** — **Free Tier is prohibited** in production for real user photos (Google may use data for model training). Production requires **Vertex AI Paid Tier** with Training Restriction guarantee
- Compliant with **Law of the Republic of Kazakhstan No. 94-V** "On Personal Data and Its Protection" (as amended 18 January 2026) and **GDPR** Art. 9 (biometric data special category)
- Users have the right to delete all personal data at any time (Right to Be Forgotten)

---

## Roadmap

- [ ] Teledermatology module — connect verified dermatologists for online consultations
- [ ] Body skincare — separate analysis and catalog for body skin concerns (back acne, xerosis)
- [ ] Premium subscription — advanced AI reports, GenAI effect simulation, exclusive catalog
- [ ] Flo Health integration — adapt recommendations based on menstrual cycle phase
- [ ] On-device inference — MobileNetV3 for offline skin analysis without network

---

## Authors

| Role | Name |
|---|---|
| Developer | Zhakyupbekova D.B. |
| Scientific Supervisor | Martyntsov N.V. |

**College of LLP "Astana IT University"**
Specialty: 06130100 — Software Engineering
Astana, 2026
