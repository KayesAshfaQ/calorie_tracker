# MVP v1.0 Plan: Firebase AI Calorie Tracker

> **Repository:** `/Users/asfaqkayes/Developer/flutter/calorie_tracker`
> **Status:** 🎯 Active Specification for MVP v1.0
> **Focus:** Pure Calorie & Macro Intake Tracking (All burned/activity features removed)

---

## 1. Executive Summary & MVP Scope

Calorie Tracker v1.0 is a streamlined, AI-first calorie tracking Flutter app. In this version, all fitness/burned activity tracking features are removed to focus exclusively on **frictionless food logging via natural language text or camera photos using Firebase Vertex AI (`firebase_vertexai`)**.

### Confirmed Preferences & Architecture Decisions
1. **AI SDK**: Firebase Vertex AI (`firebase_vertexai`) integration.
2. **AI Input Modal Style**: Sliding **Modal Bottom Sheet** (`showModalBottomSheet`).
3. **Domain Consolidation**:
   - Delete legacy placeholder `lib/features/tracker/screens/tracker_screen.dart`.
   - **`HomeTab` IS the Calorie Tracker dashboard** (shows intake ring, macros, and logged food entries).
   - All state management (food entries `List<FoodEntry>`, total intake, macro totals, daily goal targets) is consolidated inside **`TrackerProvider`**.

### Core User Flow
1. **Home Screen Dashboard**: Shows Daily Target vs Eaten calories, remaining calorie ring, macro split (Carbs, Protein, Fat), and logged meals for the day.
2. **Floating Action Button (Center Navigation)**: Displays a dual-mode **Modal Bottom Sheet** for **Text Input** or **Camera/Gallery Photo Input**.
3. **Firebase AI Engine (`firebase_vertexai`)**: Extracts structured nutrition JSON from text prompts (e.g. *"2 boiled eggs and a brown bread toast"*) or meal photos using Gemini 1.5 Flash.
4. **Confirmation Card UI**: Shows parsed food items, calorie count, and macro breakdown in an editable confirmation modal before adding to the daily log.
5. **Settings Screen**: Displays user profile goals (Calorie Goal, Macro split, Diet preferences) computed from onboarding.

---

## 2. Navigation & Screen Architecture

```
lib/
├── core/
│   ├── services/
│   │   ├── firebase_ai_service.dart     # Firebase Vertex AI (Text & Image Vision prompts)
│   │   └── local_storage_service.dart   # SharedPreferences persistence for meals & settings
│   ├── theme/
│   │   └── app_theme.dart               # Theme tokens & colors (#93C93E primary green)
│   └── utils/
│       └── calorie_calculator.dart      # BMR & TDEE calculation formulas
├── features/
│   ├── home/
│   │   ├── screens/
│   │   │   ├── home_screen.dart         # Scaffold with 3-item nav (Home, Floating Center, Settings)
│   │   │   └── home_tab.dart            # Calorie ring, macro bars, and logged meals list
│   │   └── widgets/
│   │       ├── calorie_summary_card.dart# Cleaned summary card (NO burned section)
│   │       ├── main_calorie_ring.dart   # Remaining = Goal - Eaten
│   │       ├── macro_nutrient_rings.dart# Protein, Carbs, Fat breakdown
│   │       └── meal_list_card.dart      # Daily logged food entries list
│   ├── logging/
│   │   ├── models/
│   │   │   └── food_entry.dart          # Model (id, name, calories, protein, carbs, fat, timestamp)
│   │   ├── screens/
│   │   │   └── ai_input_dialog.dart     # Floating center modal (Text input / Camera picker)
│   │   └── widgets/
│   │       └── meal_confirmation_card.dart # Editable confirmation modal before saving
│   ├── settings/
│   │   └── screens/
│   │       └── settings_screen.dart     # User profile, daily target, diet preferences
│   ├── tracker/
│   │   └── providers/
│   │       └── tracker_provider.dart    # Daily food logs, total calories, remaining calculation
│   └── setup/                           # Account onboarding screens (Class 01)
```

---

## 3. Step-by-Step Implementation Roadmap

### Phase 1: Burned Feature Removal & Domain Cleanup
**Objective:** Strip out all burned/activity widgets, delete legacy placeholder screens, and consolidate state into `TrackerProvider`.

- [x] **Remove `ActivitySummary` Widget**: Delete `lib/features/home/widgets/activity_summary.dart`.
- [x] **Delete Legacy Tracker Placeholder**: Delete `lib/features/tracker/screens/tracker_screen.dart`.
- [x] **Update `CalorieSummaryCard`**: Remove activity section and burned divider lines.
- [x] **Refactor `MainCalorieRing`**:
  - Remove `burned` metric.
  - Simplify calculation: $\text{Remaining} = \max(0, \text{Target Calories} - \text{Eaten Calories})$.
  - Progress ratio: $\frac{\text{Eaten}}{\text{Target}}$.

---

### Phase 2: Navigation Redesign (3 Bottom Nav Items)
**Objective:** Replace 5-tab navigation bar with clean 3-item navigation layout containing a center floating action button.

- [x] **Redesign `HomeScreen` (`lib/features/home/screens/home_screen.dart`)**:
  - Left Item: `Icons.home_rounded` (**Home**)
  - Center Item: `FloatingActionButton` / `Icons.add` (**AI Meal Log**)
  - Right Item: `Icons.settings_rounded` (**Settings**)
- [x] **Floating Action Button Behavior**:
  - Tapping the center button pops up `AIInputDialog` as a modal bottom sheet.

---

### Phase 3: Firebase AI Integration (`firebase_vertexai`)
**Objective:** Set up Firebase Vertex AI SDK to analyze text descriptions and food photos into structured JSON.

- [x] **Dependencies Update (`pubspec.yaml`)**:
  - Add `firebase_core: ^3.6.0` and `firebase_vertexai: ^1.3.0` (or `google_generative_ai: ^0.4.6`).
- [x] **Service Implementation (`lib/core/services/firebase_ai_service.dart`)**:
  - Initialise `FirebaseVertexAI.instance.generativeModel(model: 'gemini-1.5-flash')`.
  - **Structured Response Prompt**:
    ```text
    Analyze the food description or image. Return ONLY a valid raw JSON object:
    {
      "food_name": "Scrambled Eggs with Avocado Toast",
      "calories": 420,
      "protein_g": 18.5,
      "carbs_g": 24.0,
      "fat_g": 26.0,
      "serving_size": "2 eggs, 1 slice toast, 1/2 avocado",
      "meal_type": "Breakfast"
    }
    ```
  - Method 1: `analyzeTextPrompt(String userText)`
  - Method 2: `analyzeImageFile(File imageFile, [String? optionalText])`

---

### Phase 4: AI Input Modal & Confirmation Card UI
**Objective:** Provide a sleek input dialog and confirmation card before committing data to state.

- [x] **Build `AIInputDialog` (`lib/features/logging/screens/ai_input_dialog.dart`)**:
  - Tab 1: **Text Log** — Text field for prompt (e.g. *"A bowl of oats with milk and honey"*).
  - Tab 2: **Photo Log** — Buttons for **Take Photo (Camera)** or **Upload (Gallery)**.
  - Action: "Analyze Meal with AI" button triggers loading state.
- [x] **Build `MealConfirmationCard` (`lib/features/logging/widgets/meal_confirmation_card.dart`)**:
  - Displays parsed food name, calculated calories, protein, carbs, fat, and meal type.
  - Editable fields so user can adjust values if AI estimate needs tweaking.
  - Buttons: **"Confirm & Log Meal"** or **"Cancel"**.

---

### Phase 5: State & Local Storage Management
**Objective:** Store logged meals persistently and maintain total intake state.

- [ ] **Define `FoodEntry` Model (`lib/features/logging/models/food_entry.dart`)**:
  - JSON serialization/deserialization for `SharedPreferences`.
- [ ] **Update `TrackerProvider`**:
  - Maintain daily meal list `List<FoodEntry>`.
  - Calculated getters: `int totalCaloriesEaten`, `double totalProtein`, `double totalCarbs`, `double totalFat`.
  - Action methods: `addMeal(FoodEntry entry)`, `deleteMeal(String id)`.
- [ ] **Update `LocalStorageService`**:
  - Persist daily entries under date keys (`food_entries_YYYY-MM-DD`).

---

### Phase 6: Settings Screen Implementation
**Objective:** Provide a Settings tab for viewing and updating user goals.

- [ ] **Build `SettingsScreen` (`lib/features/settings/screens/settings_screen.dart`)**:
  - User profile summary (Name, Gender, Age, Height, Weight, Goal).
  - Daily Target Calories setting card with edit capability.
  - Dietary Preference display (Classic, Keto, Vegan, etc.).

---

## 4. Verification Checklist for v1.0 MVP
- [ ] `flutter analyze` passes with zero errors and zero warnings.
- [ ] Burned / activity references completely removed from Home tab.
- [ ] Bottom navigation displays exactly 3 items (Home, Floating Center Add, Settings).
- [ ] Center Floating Button launches AI input sheet.
- [ ] Firebase AI parses both text prompts and photo inputs into structured calories & macros.
- [ ] Confirmation card allows user review/editing before saving.
- [ ] Logged meals correctly reflect on Home ring and persistence survives app restarts.
