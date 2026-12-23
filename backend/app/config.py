"""Application configuration loaded from environment variables."""

from __future__ import annotations

import os
from dataclasses import dataclass, field


@dataclass(frozen=True)
class Settings:
    app_name: str = "AI CAR DIAGNOSTIC API"
    app_version: str = "0.1.0-phase1"
    app_env: str = field(default_factory=lambda: os.getenv("APP_ENV", "development"))
    database_url: str = field(
        default_factory=lambda: os.getenv(
            "DATABASE_URL", "sqlite:///./ai_car_diagnostic.db"
        )
    )
    ai_provider: str = field(default_factory=lambda: os.getenv("AI_PROVIDER", "none"))
    # Server-side only; never returned to clients.
    ai_api_key: str = field(default_factory=lambda: os.getenv("AI_API_KEY", ""))
    cors_origins: list[str] = field(
        default_factory=lambda: [
            origin.strip()
            for origin in os.getenv(
                "CORS_ORIGINS", "http://localhost:3000,http://localhost:8080,*"
            ).split(",")
            if origin.strip()
        ]
    )

    @property
    def is_ai_configured(self) -> bool:
        return bool(self.ai_api_key and self.ai_provider.lower() not in ("", "none"))


settings = Settings()
