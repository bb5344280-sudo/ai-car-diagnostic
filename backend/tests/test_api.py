"""Basic backend tests for Phase 1 REST API."""

from __future__ import annotations

import os
import tempfile
import unittest

from app.config import settings
from app.db import database
from app.main import (
    create_session,
    health_check,
    list_manufacturers,
    list_sessions,
    search_dtc,
)
from app.schemas.diagnostic import DiagnosticSessionCreate


class BackendApiTest(unittest.TestCase):
    def setUp(self) -> None:
        self._tmp = tempfile.NamedTemporaryFile(suffix=".db", delete=False)
        self._tmp.close()
        self._orig_url = settings.database_url
        database.settings = type(settings)(
            database_url=f"sqlite:///{self._tmp.name}",
            app_env="test",
        )
        database.init_db()

    def tearDown(self) -> None:
        database.settings = settings
        if os.path.exists(self._tmp.name):
            os.remove(self._tmp.name)

    def test_health(self) -> None:
        res = health_check()
        self.assertEqual(res.status, "ok")
        self.assertEqual(res.database_backend, "sqlite")
        self.assertFalse(res.ai_configured)

    def test_manufacturers_and_dtc_search(self) -> None:
        makes = list_manufacturers()
        names = {m.name for m in makes}
        self.assertIn("Toyota", names)
        self.assertIn("Renault", names)
        self.assertIn("Peugeot", names)
        self.assertIn("Citroën", names)

        p_codes = search_dtc(q="", category="P", generic_only=True)
        self.assertTrue(len(p_codes) >= 3)
        self.assertTrue(all(c.is_generic and c.category == "P" for c in p_codes))

        b_codes = search_dtc(q="B1000", category="B", generic_only=False)
        self.assertEqual(len(b_codes), 1)
        self.assertFalse(b_codes[0].is_generic)

    def test_create_and_list_session(self) -> None:
        created = create_session(
            DiagnosticSessionCreate(
                mode="manual",
                manufacturer="Toyota",
                model="Corolla",
                year=2020,
                engine="1.6 Valvematic",
                fuel_type="Petrol",
                displacement="1.6L",
                complaint="Rough idle when cold",
                dtc_codes=["p0171"],
                symptoms=["rough_idle", "hard_starting"],
                observed_readings={"Battery Voltage": "12.4 V"},
                data_source="manual",
            )
        )
        sessions = list_sessions()
        self.assertEqual(len(sessions), 1)
        self.assertEqual(sessions[0].id, created.id)
        self.assertEqual(sessions[0].dtc_codes, ["P0171"])


if __name__ == "__main__":
    unittest.main()
