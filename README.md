# AI CAR DIAGNOSTIC

Professional, modular automotive diagnostic platform (**Flutter + FastAPI**, **Arabic RTL / English LTR**).

## Structure

- `frontend/` — Flutter Material 3 Android & Web client (8 modules, AR/EN RTL/LTR)
- `backend/` — Python FastAPI REST API + SQLite (PostgreSQL-ready via `DATABASE_URL`)
- `docs/` — Architecture document (`ARCHITECTURE.md`) & Phase 1 implementation plan

## Running Locally

### Backend (FastAPI)
```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

### Frontend (Flutter)
```bash
cd frontend
flutter pub get
flutter test
flutter run
```

## Downloading the Android APK

Go to the **Releases** or **Actions** tab of this repository to download `app-release.apk` generated automatically by GitHub Actions on every `v*` tag push.
