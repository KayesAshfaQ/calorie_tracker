# Master Plan: Calorie Tracker v1.0 MVP

> **Location:** `/Users/asfaqkayes/Developer/flutter/calorie_tracker`
> **Primary Plan Artifact:** [`docs/plans/V1_MVP_CALORIE_TRACKER_PLAN.md`](docs/plans/V1_MVP_CALORIE_TRACKER_PLAN.md)

---

## 📌 Scope & Key Changes for v1.0 MVP

1. **Intake-Only Tracking**:
   - All "Burned" / fitness activity tracking features removed.
   - Core metrics: Calorie Target vs Eaten Calories, Remaining Calorie Ring, Macro split (Carbs, Protein, Fat).

2. **3-Item Bottom Navigation Layout**:
   - **Home**: Dashboard showing calorie ring, macro bars, and logged meals list.
   - **Center Floating Button**: Opens dual-mode AI input modal (Text or Camera/Gallery image).
   - **Settings**: Profile summary, Daily Calorie Goal target settings, and preferences.

3. **Firebase AI Integration (`firebase_vertexai`)**:
   - Analyzes natural language text prompts (e.g. *"2 boiled eggs and avocado toast"*) or meal photos.
   - Extracts structured JSON (food name, calories, protein, carbs, fat, serving size).
   - Displays an interactive **Confirmation Card** for user review/editing before saving.

4. **Domain Consolidation**:
   - Consolidated `HomeTab` as the single main intake tracking dashboard.
   - Centralized food logging and daily targets inside **`TrackerProvider`**.
   - Removed legacy `lib/features/tracker/screens/tracker_screen.dart` placeholder.

---

## 📂 Plan Artifact Index

- 📄 **`docs/plans/V1_MVP_CALORIE_TRACKER_PLAN.md`**: Complete architecture, service interfaces, UI specs, and step-by-step roadmap for v1.0 MVP.
- 📄 **`docs/plans/CLASS_01_CALORIE_TRACKER_BASE.md`**: Completed & verified onboarding setup flow.
