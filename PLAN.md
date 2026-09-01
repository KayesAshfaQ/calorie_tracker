# Master Curriculum & Implementation Plan: Calorie Tracker & AI Apps

> **Location:** `/Users/asfaqkayes/Developer/flutter/calorie_tracker`
> **Goal:** Complete multi-class implementation plan for building Calorie Tracking ("Cal AI" style) and Plant Identification ("FloraID" style) Flutter mobile applications.

---

## 📚 Course & App Roadmap Index

| Class | Topic / Module | Status | Detailed Plan File |
| :--- | :--- | :---: | :--- |
| **Class 01** | **Calorie Tracker Base & Setup Flow**<br>• Project structure & Provider setup<br>• Multi-page onboarding & user profiling<br>• Initial calorie tracking logic & theme | ✅ Completed & Verified | [`docs/plans/CLASS_01_CALORIE_TRACKER_BASE.md`](docs/plans/CLASS_01_CALORIE_TRACKER_BASE.md) |
| **Class 02** | **Full AI Calorie Estimation & Nutrition Tracking**<br>• BMR/TDEE target engine (Mifflin-St Jeor)<br>• Text/Image meal analysis via AI (Gemini/OpenAI Vision)<br>• State management & local persistence<br>• Visual nutrition dashboard & release APK build | ⏳ Pending | [`docs/plans/CLASS_02_CALORIE_ESTIMATION_APP.md`](docs/plans/CLASS_02_CALORIE_ESTIMATION_APP.md) |
| **Class 03** | **Plant Identifier & AI Recognition App**<br>• Camera viewfinder & gallery picker UI<br>• Plant classification & care guide API integration<br>• Rich plant details, diagnosis & garden history<br>• Performance optimization & release APK build | ⏳ Pending | [`docs/plans/CLASS_03_PLANT_IDENTIFIER_APP.md`](docs/plans/CLASS_03_PLANT_IDENTIFIER_APP.md) |

---

## 🛠️ Project Tech Stack & Conventions

- **Framework:** Flutter (Dart SDK `^3.13.2`)
- **State Management:** Provider (`^6.1.5+1`)
- **UI Components:** Material 3, `simple_ruler_picker`, `scroll_datetime_picker`
- **Device Capabilities:** `image_picker`, `permission_handler`
- **AI Integration:** Google Gemini 1.5 Flash Vision / OpenAI GPT-4o-mini Vision REST APIs
- **Code Quality:** Zero warnings on `flutter analyze`

---

## 📋 Comprehensive Execution Checklist

### Class 01 Checklist
- [x] Flutter project structure initialized with clean feature-first architecture (`core/`, `features/`, `setup/`).
- [x] Multi-step onboarding screen (`AccountSetupScreen`) with 10 user preference pages.
- [x] Custom color scheme and green button theme (`#88C946`).
- [x] Initial `TrackerProvider` and basic calorie screen verified with zero lint errors.

### Class 02 Checklist
- [ ] Implement `CalorieCalculator` utility (BMR, TDEE, macronutrient splitting).
- [ ] Create `FoodItem` and `DailySummary` models.
- [ ] Build `AINutritionService` using Gemini Vision / OpenAI API for text/photo nutrition estimation.
- [ ] Create `AddFoodScreen` with AI photo scan & text meal description.
- [ ] Refactor `TrackerProvider` to handle macro progress bars and daily food logs.
- [ ] Implement `StorageService` for local data persistence.
- [ ] Polish `TrackerScreen` dashboard UI.
- [ ] Run static analysis & build release APK (`flutter build apk --release`).

### Class 03 Checklist
- [ ] Create `lib/features/plant_identifier/` module directory structure.
- [ ] Build `PlantScanScreen` with camera framing overlay and gallery photo picker.
- [ ] Implement `PlantInfo` and `PlantCareGuide` models.
- [ ] Build `PlantAIService` using Gemini Vision API for plant identification and care prompt parsing.
- [ ] Create `PlantResultScreen` showing confidence score, plant metadata, and care cards.
- [ ] Build `MyPlantsScreen` for viewing saved garden history.
- [ ] Implement `PlantProvider` with local persistence.
- [ ] Conduct performance review and build release APK (`flutter build apk --release --split-per-abi`).

---

## 🚀 Execution Instructions
When ready to begin building features for **Class 02** or **Class 03**, follow the step-by-step tasks in the corresponding plan markdown file under `docs/plans/`.
