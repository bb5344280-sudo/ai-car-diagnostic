"""Pydantic schemas for AI CAR DIAGNOSTIC REST API."""

from __future__ import annotations

from typing import Literal
from pydantic import BaseModel, Field


class HealthResponse(BaseModel):
    status: str
    app: str
    version: str
    environment: str
    ai_configured: bool
    database_backend: str


class ManufacturerInfo(BaseModel):
    name: str
    region: str
    status: str = "schema_ready_no_invented_specs"


class DtcCodeInfo(BaseModel):
    code: str
    category: Literal["P", "B", "C", "U"]
    is_generic: bool
    system_affected: str
    description_en: str
    description_ar: str
    typical_causes: list[str]
    associated_symptoms: list[str]
    verification_tests: list[str]
    related_codes: list[str]


class DiagnosticSessionCreate(BaseModel):
    mode: Literal["obd2", "manual"] = "manual"
    manufacturer: str = Field(..., min_length=1, max_length=100)
    model: str = Field(..., min_length=1, max_length=100)
    year: int = Field(..., ge=1980, le=2030)
    engine: str | None = None
    fuel_type: str | None = None
    displacement: str | None = None
    complaint: str = ""
    operating_conditions: str = ""
    recent_repairs: str = ""
    dtc_codes: list[str] = Field(default_factory=list)
    symptoms: list[str] = Field(default_factory=list)
    observed_readings: dict[str, str] = Field(default_factory=dict)
    data_source: Literal["live", "manual"] = "manual"


class DiagnosticSessionOut(DiagnosticSessionCreate):
    id: str
    created_at: str
