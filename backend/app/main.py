"""FastAPI entrypoint for AI CAR DIAGNOSTIC backend."""

from __future__ import annotations

import json
import uuid
from contextlib import asynccontextmanager
from datetime import datetime, timezone

from fastapi import FastAPI, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware

from app.config import settings
from app.db.database import get_connection, init_db
from app.schemas.diagnostic import (
    DiagnosticSessionCreate,
    DiagnosticSessionOut,
    DtcCodeInfo,
    HealthResponse,
    ManufacturerInfo,
)
from app.services.reference_data import GENERIC_DTC_CATALOG, MANUFACTURERS


@asynccontextmanager
async def lifespan(_: FastAPI):
    init_db()
    yield


app = FastAPI(
    title=settings.app_name,
    version=settings.app_version,
    lifespan=lifespan,
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/api/v1/health", response_model=HealthResponse)
def health_check() -> HealthResponse:
    db_backend = "postgresql" if settings.database_url.startswith("postgres") else "sqlite"
    return HealthResponse(
        status="ok",
        app=settings.app_name,
        version=settings.app_version,
        environment=settings.app_env,
        ai_configured=settings.is_ai_configured,
        database_backend=db_backend,
    )


@app.get("/api/v1/vehicles/manufacturers", response_model=list[ManufacturerInfo])
def list_manufacturers() -> list[ManufacturerInfo]:
    return MANUFACTURERS


@app.get("/api/v1/dtc", response_model=list[DtcCodeInfo])
def search_dtc(
    q: str = Query(default="", description="Search code or keyword"),
    category: str | None = Query(default=None, pattern="^[PBCU]$"),
    generic_only: bool = Query(default=False),
) -> list[DtcCodeInfo]:
    query = q.strip().lower()
    results: list[DtcCodeInfo] = []
    for item in GENERIC_DTC_CATALOG:
        if category and item.category != category:
            continue
        if generic_only and not item.is_generic:
            continue
        if query:
            haystack = " ".join(
                [
                    item.code,
                    item.description_en,
                    item.description_ar,
                    item.system_affected,
                ]
            ).lower()
            if query not in haystack:
                continue
        results.append(item)
    return results


@app.get("/api/v1/sessions", response_model=list[DiagnosticSessionOut])
def list_sessions() -> list[DiagnosticSessionOut]:
    conn = get_connection()
    try:
        rows = conn.execute(
            "SELECT * FROM diagnostic_sessions ORDER BY created_at DESC"
        ).fetchall()
        return [
            DiagnosticSessionOut(
                id=row["id"],
                created_at=row["created_at"],
                mode=row["mode"],
                manufacturer=row["manufacturer"],
                model=row["model"],
                year=row["year"],
                engine=row["engine"],
                fuel_type=row["fuel_type"],
                displacement=row["displacement"],
                complaint=row["complaint"] or "",
                operating_conditions=row["operating_conditions"] or "",
                recent_repairs=row["recent_repairs"] or "",
                dtc_codes=json.loads(row["dtc_codes_json"]),
                symptoms=json.loads(row["symptoms_json"]),
                observed_readings=json.loads(row["observed_readings_json"]),
                data_source=row["data_source"],
            )
            for row in rows
        ]
    finally:
        conn.close()


@app.post("/api/v1/sessions", response_model=DiagnosticSessionOut, status_code=201)
def create_session(payload: DiagnosticSessionCreate) -> DiagnosticSessionOut:
    session_id = str(uuid.uuid4())
    created_at = datetime.now(timezone.utc).isoformat()
    conn = get_connection()
    try:
        conn.execute(
            """
            INSERT INTO diagnostic_sessions (
                id, created_at, mode, manufacturer, model, year, engine,
                fuel_type, displacement, complaint, operating_conditions,
                recent_repairs, dtc_codes_json, symptoms_json,
                observed_readings_json, data_source
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """,
            (
                session_id,
                created_at,
                payload.mode,
                payload.manufacturer.strip(),
                payload.model.strip(),
                payload.year,
                payload.engine,
                payload.fuel_type,
                payload.displacement,
                payload.complaint,
                payload.operating_conditions,
                payload.recent_repairs,
                json.dumps([c.strip().upper() for c in payload.dtc_codes if c.strip()]),
                json.dumps(payload.symptoms),
                json.dumps(payload.observed_readings),
                payload.data_source,
            ),
        )
        conn.commit()
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc)) from exc
    finally:
        conn.close()

    return DiagnosticSessionOut(
        id=session_id,
        created_at=created_at,
        **payload.model_dump(),
    )
