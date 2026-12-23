/// Origin of any diagnostic measurement to guarantee zero fabricated data.
enum DataSourceType {
  live,
  manual,
  reference,
  unavailable,
}

/// Diagnostic operating mode.
enum DiagnosticMode {
  obd2,
  manual,
}

/// Vehicle identification model used across sessions.
class VehicleProfile {
  final String manufacturer;
  final String model;
  final int year;
  final String engine;
  final String fuelType;
  final String displacement;

  const VehicleProfile({
    required this.manufacturer,
    required this.model,
    required this.year,
    this.engine = '',
    this.fuelType = 'Petrol',
    this.displacement = '',
  });

  String get displayName => '$year $manufacturer $model'.trim();

  VehicleProfile copyWith({
    String? manufacturer,
    String? model,
    int? year,
    String? engine,
    String? fuelType,
    String? displacement,
  }) {
    return VehicleProfile(
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      year: year ?? this.year,
      engine: engine ?? this.engine,
      fuelType: fuelType ?? this.fuelType,
      displacement: displacement ?? this.displacement,
    );
  }
}

/// Searchable DTC entry (generic SAE J2012 or manufacturer-specific).
class DtcEntry {
  final String code;
  final String category; // P, B, C, U
  final bool isGeneric;
  final String systemEn;
  final String systemAr;
  final String descriptionEn;
  final String descriptionAr;
  final List<String> typicalCauses;
  final List<String> associatedSymptoms;
  final List<String> verificationTests;
  final List<String> relatedCodes;

  const DtcEntry({
    required this.code,
    required this.category,
    required this.isGeneric,
    required this.systemEn,
    required this.systemAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.typicalCauses,
    required this.associatedSymptoms,
    required this.verificationTests,
    required this.relatedCodes,
  });
}

/// Live OBD-II PID descriptor — never stores invented readings.
class LivePidParameter {
  final String pidHex;
  final String key;
  final String labelEn;
  final String labelAr;
  final String unit;
  final double? value;
  final bool isSupported;
  final DataSourceType source;

  const LivePidParameter({
    required this.pidHex,
    required this.key,
    required this.labelEn,
    required this.labelAr,
    required this.unit,
    this.value,
    this.isSupported = true,
    this.source = DataSourceType.unavailable,
  });
}

/// Automotive sensor electrical testing procedure (no assumed universal pinouts).
class SensorTestingGuide {
  final String id;
  final String code;
  final String nameEn;
  final String nameAr;
  final String supportedPinConfigs;
  final String functionEn;
  final String functionAr;
  final String principleEn;
  final String principleAr;
  final List<String> commonSymptoms;
  final String pinoutNoteEn;
  final String pinoutNoteAr;
  final String powerGroundSignalEn;
  final String multimeterProcedureEn;
  final String oscilloscopeProcedureEn;
  final String wiringDiagnosisEn;
  final String confirmationEn;
  final List<String> commonMistakes;

  const SensorTestingGuide({
    required this.id,
    required this.code,
    required this.nameEn,
    required this.nameAr,
    required this.supportedPinConfigs,
    required this.functionEn,
    required this.functionAr,
    required this.principleEn,
    required this.principleAr,
    required this.commonSymptoms,
    required this.pinoutNoteEn,
    required this.pinoutNoteAr,
    required this.powerGroundSignalEn,
    required this.multimeterProcedureEn,
    required this.oscilloscopeProcedureEn,
    required this.wiringDiagnosisEn,
    required this.confirmationEn,
    required this.commonMistakes,
  });
}

/// Stored diagnostic session (Mode A or Mode B).
class DiagnosticSession {
  final String id;
  final DateTime createdAt;
  final DiagnosticMode mode;
  final VehicleProfile vehicle;
  final List<String> dtcCodes;
  final String customerComplaint;
  final List<String> symptomKeys;
  final String operatingConditions;
  final String recentRepairs;
  final Map<String, String> observedReadings;
  final DataSourceType dataSource;

  const DiagnosticSession({
    required this.id,
    required this.createdAt,
    required this.mode,
    required this.vehicle,
    required this.dtcCodes,
    required this.customerComplaint,
    required this.symptomKeys,
    required this.operatingConditions,
    required this.recentRepairs,
    required this.observedReadings,
    required this.dataSource,
  });
}
