# AI CAR DIAGNOSTIC — Technical Architecture

## 1. System Overview

**AI CAR DIAGNOSTIC** is a modular, production-oriented automotive diagnostic platform designed for mechanics, automotive technicians, and vehicle owners. It unifies two diagnostic workflows into one evidence-based diagnostic engine:

- **Mode A (Automatic OBD-II):** Real-time communication with ELM327-compatible adapters over Bluetooth Classic / BLE for standard OBD-II PIDs, DTCs (stored, pending, permanent), freeze-frame data, and safe DTC clearing.
- **Mode B (Manual Diagnosis):** Structured intake of vehicle identification, fault codes, customer complaints, multi-select symptoms, operating conditions, recent repairs, and manual multimeter/oscilloscope measurements.

## 2. Layered Architecture

```mermaid
flowchart TB
    subgraph Mobile["Flutter Mobile / Desktop Client (Material 3, AR RTL / EN LTR)"]
        UI["Feature Screens (8 Navigation Modules)"]
        State["AppState Controller (ChangeNotifier)"]
        L10n["AppLocalizations (EN / AR)"]
        LocalDB["Local Storage Service"]
        OBD["OBD2 Service Interface (ELM327 in Phase 2)"]
        API["REST API Client"]
    end

    subgraph Backend["FastAPI Backend (Python 3.12)"]
        Routers["REST Routers (/health, /vehicles, /dtc, /sessions, /ai, /audio)"]
        Services["Domain Services (DTC, Session, AI Engine, Audio Pipeline)"]
        DB["SQLAlchemy Layer (SQLite local / PostgreSQL cloud)"]
        LLM["External AI Provider (Server-side API Key Only)"]
    end

    UI --> State
    UI --> L10n
    State --> LocalDB
    State --> OBD
    State --> API
    API --> Routers
    Routers --> Services
    Services --> DB
    Services --> LLM
```

## 3. Core Engineering Principles

1. **Zero Fabricated Data:** The application never invents sensor readings, pinouts, torque/resistance specs, or diagnostic conclusions. All readings are tagged with their origin (`live`, `manual`, `reference`, or `unavailable`).
2. **Evidence-Based Diagnosis (Never DTC-Only):** Fault codes are treated as starting clues. The AI root cause engine (A–J structured report) separates sensor faults, wiring faults, connector issues, power supply, grounding, ECU, mechanical, air leaks, and fuel delivery problems.
3. **No Universal Pinouts:** Electrical testing procedures explicitly support 2/3/4/5-pin sensors and require vehicle-specific service documentation for exact pin assignments.
4. **Security by Design:** API keys are strictly held in backend environment variables (`.env`), never embedded in the Flutter client. Clearing DTCs always requires explicit user confirmation.
5. **Bilingual First:** Full English (LTR) and Arabic (RTL) support at the root `MaterialApp` level, switching live from Settings.

## 4. Storage Strategy

- **Local Development / Offline-First:** SQLite (`ai_car_diagnostic.db`) for backend and structured local persistence on device.
- **Cloud Deployment Path:** Standard SQLAlchemy ORM schema designed to switch from `sqlite:///...` to `postgresql+psycopg://...` via `DATABASE_URL` environment variable without rewriting business logic.

## 5. Module Breakdown

| Module | Phase | Responsibility |
| --- | --- | --- |
| Core UI, Theme, Localization, Navigation | Phase 1 | Material 3 dark automotive theme, AR/EN RTL/LTR, 8-section responsive shell |
| Backend Scaffold (FastAPI + SQLite) | Phase 1 | Health, vehicle makes taxonomy, DTC search, session persistence REST endpoints |
| ELM327 / OBD-II Driver | Phase 2 | Bluetooth Classic & BLE discovery, AT init, protocol detection, PID polling, DTC read/clear |
| Manual Diagnosis & Session Manager | Phase 3 | Full manual diagnostic intake, persistence, editing, deletion |
| AI Root Cause Engine | Phase 4 | Backend structured reasoning combining DTCs, live/manual data, symptoms, and acoustics |
| Engine Sound Analysis | Phase 5 | Audio capture, quality gating, denoising, FFT/feature extraction, repetitive pattern detection |
| Electrical Testing & Reports | Phase 6 | Expanded sensor procedures, PDF report export (EN & AR), full history archive |
| Hardware QA & Android Release | Phase 7 | Real vehicle/adapter testing, RTL/LTR QA, performance tuning, release APK/AAB |

## 6. Security & Reliability

- Strict Pydantic validation on backend inputs.
- Explicit error handling and timeout management for network and Bluetooth operations.
- Clear distinction between generic SAE J2012 OBD-II codes and manufacturer-specific codes.
- Mandatory confirmation dialog before transmitting OBD-II Mode `04` (Clear DTCs).
