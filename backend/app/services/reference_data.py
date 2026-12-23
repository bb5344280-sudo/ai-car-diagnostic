"""Manufacturer taxonomy and generic SAE J2012 OBD-II reference catalog.

Important: No vehicle-specific specifications, pinouts, or fabricated tolerances
are stored here. Manufacturer-specific data requires verified service manuals.
"""

from __future__ import annotations

from app.schemas.diagnostic import DtcCodeInfo, ManufacturerInfo

MANUFACTURERS: list[ManufacturerInfo] = [
    ManufacturerInfo(name="Toyota", region="Japan"),
    ManufacturerInfo(name="Hyundai", region="South Korea"),
    ManufacturerInfo(name="Kia", region="South Korea"),
    ManufacturerInfo(name="Renault", region="France"),
    ManufacturerInfo(name="Peugeot", region="France"),
    ManufacturerInfo(name="Citroën", region="France"),
    ManufacturerInfo(name="Volkswagen", region="Germany"),
    ManufacturerInfo(name="Audi", region="Germany"),
    ManufacturerInfo(name="Mercedes-Benz", region="Germany"),
    ManufacturerInfo(name="BMW", region="Germany"),
    ManufacturerInfo(name="Ford", region="USA"),
    ManufacturerInfo(name="Nissan", region="Japan"),
    ManufacturerInfo(name="Honda", region="Japan"),
    ManufacturerInfo(name="Chevrolet", region="USA"),
    ManufacturerInfo(name="Other", region="Global"),
]

GENERIC_DTC_CATALOG: list[DtcCodeInfo] = [
    DtcCodeInfo(
        code="P0171",
        category="P",
        is_generic=True,
        system_affected="Fuel and Air Metering (Bank 1)",
        description_en="System Too Lean (Bank 1)",
        description_ar="خليط الوقود فقير جداً (الضفة 1)",
        typical_causes=[
            "Unmetered air / vacuum leak after MAF sensor",
            "Contaminated or drifting MAF sensor",
            "Low fuel pressure or restricted fuel filter/injector",
            "Exhaust leak upstream of upstream O2 sensor",
        ],
        associated_symptoms=["Rough idle", "Poor acceleration", "Hard starting"],
        verification_tests=[
            "Compare STFT/LTFT at idle vs elevated RPM (live data required)",
            "Smoke-test intake and vacuum lines",
            "Verify fuel pressure against vehicle service manual",
            "Inspect upstream O2 sensor wiring and ground integrity",
        ],
        related_codes=["P0174", "P0101", "P0300"],
    ),
    DtcCodeInfo(
        code="P0300",
        category="P",
        is_generic=True,
        system_affected="Ignition / Combustion System",
        description_en="Random/Multiple Cylinder Misfire Detected",
        description_ar="تم اكتشاف اختلال إشعال عشوائي / متعدد الأسطوانات",
        typical_causes=[
            "Ignition coils, spark plugs, or secondary wiring fault",
            "Vacuum leak or lean air-fuel mixture",
            "Fuel delivery irregularity or injector issue",
            "Mechanical compression / valve timing fault",
        ],
        associated_symptoms=["Engine misfire", "Engine vibration", "Rough idle", "Loss of power"],
        verification_tests=[
            "Record Mode $06 misfire counts per cylinder when supported",
            "Inspect spark plugs and coil packs",
            "Check fuel trims and fuel rail pressure",
            "Perform relative compression test if mechanical fault suspected",
        ],
        related_codes=["P0301", "P0302", "P0303", "P0304", "P0171"],
    ),
    DtcCodeInfo(
        code="P0101",
        category="P",
        is_generic=True,
        system_affected="Fuel and Air Metering",
        description_en="Mass or Volume Air Flow Circuit Range/Performance",
        description_ar="أداء / نطاق دائرة حساس كتلة تدفق الهواء (MAF)",
        typical_causes=[
            "Air intake boot tear or unmetered air leak",
            "Contaminated MAF sensing element",
            "Connector terminal fretting, open or high resistance in wiring",
            "Restricted air filter or PCV fault",
        ],
        associated_symptoms=["Poor acceleration", "Excessive fuel consumption", "Black smoke"],
        verification_tests=[
            "Inspect intake ducting between MAF and throttle body",
            "Check MAF power, ground, and signal wiring with multimeter",
            "Verify plausible g/s reading at warm idle against service manual",
        ],
        related_codes=["P0100", "P0102", "P0171"],
    ),
    DtcCodeInfo(
        code="P0118",
        category="P",
        is_generic=True,
        system_affected="Fuel and Air Metering / Cooling",
        description_en="Engine Coolant Temperature Circuit High Input",
        description_ar="دخل مرتفع في دائرة حساس حرارة سائل التبريد (ECT)",
        typical_causes=[
            "Open circuit in ECT signal or ground wire",
            "Corroded or disconnected ECT connector",
            "Faulty ECT thermistor (verify resistance vs manual)",
            "ECU input fault (only after ruling out wiring and sensor)",
        ],
        associated_symptoms=["Hard starting", "Excessive fuel consumption", "Engine overheating"],
        verification_tests=[
            "Check live ECT reading compared to ambient cold-soak temperature",
            "Test 5V reference and sensor ground at connector",
            "Perform wiggle test on ECT harness",
        ],
        related_codes=["P0115", "P0116", "P0117"],
    ),
    DtcCodeInfo(
        code="P0335",
        category="P",
        is_generic=True,
        system_affected="Ignition / Speed Sensing",
        description_en="Crankshaft Position Sensor A Circuit Malfunction",
        description_ar="عطل في دائرة حساس وضع عمود المرفق (CKP)",
        typical_causes=[
            "Damaged wiring harness or loose connector pin",
            "Power/ground supply fault (for Hall-effect sensors)",
            "Damaged reluctor wheel or excessive air gap",
            "Failed CKP sensor element",
        ],
        associated_symptoms=["Hard starting", "Engine stalling", "Engine misfire"],
        verification_tests=[
            "Verify RPM signal present while cranking",
            "Capture CKP waveform with oscilloscope if available",
            "Inspect harness for heat or abrasion damage",
        ],
        related_codes=["P0336", "P0340"],
    ),
    DtcCodeInfo(
        code="B1000",
        category="B",
        is_generic=False,
        system_affected="Body Control System (Manufacturer-Specific)",
        description_en="Manufacturer-specific body control code — consult vehicle service manual",
        description_ar="كود تحكم بهيكل السيارة خاص بالشركة المصنعة — راجع دليل الصيانة",
        typical_causes=["Depends on manufacturer and body control module definition"],
        associated_symptoms=["Varies by manufacturer"],
        verification_tests=["Confirm exact code definition in OEM service documentation"],
        related_codes=[],
    ),
    DtcCodeInfo(
        code="C0035",
        category="C",
        is_generic=True,
        system_affected="Chassis / ABS Wheel Speed",
        description_en="Left Front Wheel Speed Sensor Circuit",
        description_ar="دائرة حساس سرعة العجلة الأمامية اليسرى (ABS)",
        typical_causes=[
            "Damaged wheel speed sensor wiring near suspension",
            "Debris or damage on tone ring",
            "Corroded connector or faulty wheel speed sensor",
        ],
        associated_symptoms=["ABS/stability warning lamp"],
        verification_tests=[
            "Compare wheel speed live readings while driving safely",
            "Inspect sensor harness and tone ring",
        ],
        related_codes=["C0040", "C0045", "C0050"],
    ),
    DtcCodeInfo(
        code="U0100",
        category="U",
        is_generic=True,
        system_affected="Network / CAN Communication",
        description_en="Lost Communication With ECM/PCM A",
        description_ar="فقدان الاتصال مع وحدة التحكم بالمحرك (ECM/PCM)",
        typical_causes=[
            "Missing ECM power or ground supply",
            "CAN-H / CAN-L wiring open, short, or termination fault",
            "Blown fuse or faulty main relay",
            "Module internal fault (confirm only after network checks)",
        ],
        associated_symptoms=["Hard starting", "Engine stalling", "Loss of power"],
        verification_tests=[
            "Verify battery voltage and ECM fuses/relays",
            "Check CAN bus resistance (battery disconnected) per manual",
            "Inspect gateway and ECM connectors",
        ],
        related_codes=["U0101", "U0121", "U0140"],
    ),
]
