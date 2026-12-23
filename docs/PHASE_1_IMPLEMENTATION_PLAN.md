# AI CAR DIAGNOSTIC — Phase 1 Implementation Plan

## Scope of Phase 1

1. **Workspace & Toolchain Verification**
   - Verify Flutter SDK, Dart SDK, Python 3.12, SQLite, Android SDK.
2. **Architecture & Directory Structure**
   - Create `/home/antigravity/ai_car_diagnostic` with separated `frontend/`, `backend/`, and `docs/`.
3. **Backend Foundation (FastAPI)**
   - Implement configuration (`pydantic`-style env config, zero hardcoded secrets).
   - Implement SQLite database layer designed for PostgreSQL migration via `DATABASE_URL`.
   - Implement REST endpoints:
     - `GET /api/v1/health`
     - `GET /api/v1/vehicles/manufacturers`
     - `GET /api/v1/dtc` (searchable, filterable by P/B/C/U and generic/manufacturer-specific)
     - `GET /api/v1/sessions` and `POST /api/v1/sessions`
   - Provide automated API tests.
4. **Flutter Frontend Foundation**
   - Material 3 dark automotive theme (deep charcoal `#0B111A`, slate cards `#121C2B`, blue `#2196F3` & cyan `#00E5FF` accents).
   - Complete English (LTR) and Arabic (RTL) localization via `AppLocalizations` and Flutter `flutter_localizations`.
   - Responsive navigation shell (`NavigationRail` on tablet/desktop width, `NavigationDrawer` / `BottomNavigationBar` on mobile) covering all 8 required destinations:
     1. Dashboard
     2. OBD2 Scanner
     3. Manual Diagnosis
     4. AI Diagnosis
     5. Engine Sound Analysis
     6. Vehicle Database (with Manufacturers, DTC Search, and Sensor Electrical Testing Guide tabs)
     7. Diagnostic History
     8. Settings
5. **Functional Phase 1 Workflows**
   - Selecting a vehicle updates Dashboard and Manual Diagnosis context.
   - Creating a manual diagnostic session with vehicle details, DTCs, complaints, multi-select symptoms (all 13 categories), operating conditions, recent repairs, and manual sensor readings saves immediately into Diagnostic History and populates AI Diagnosis preview.
   - Searching and filtering generic SAE J2012 DTC codes (P/B/C/U) and reading the 12-step electrical testing guide for all 9 sensors (MAF, MAP, TPS, ECT, IAT, CKP, CMP, O2, Fuel Pressure).
   - Live switching between English (LTR) and Arabic (RTL) in Settings.
   - Strict separation between live/unconnected OBD2 states and manual data (never inventing live readings).
6. **Verification**
   - Run `flutter analyze` and fix any issues.
   - Run `flutter test` (widget, localization/RTL, and diagnostic model tests).
   - Verify backend Python syntax/tests.
