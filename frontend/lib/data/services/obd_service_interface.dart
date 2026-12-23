import '../models/diagnostic_models.dart';

/// Connection lifecycle for ELM327-compatible adapters (implemented in Phase 2).
enum ObdConnectionState {
  disconnected,
  scanning,
  connecting,
  initializing,
  connected,
  error,
}

/// Abstract OBD-II adapter contract to allow real Bluetooth Classic / BLE drivers
/// in Phase 2 without coupling UI screens to hardware plugins.
abstract class ObdServiceInterface {
  ObdConnectionState get state;
  String? get connectedDeviceName;
  String? get detectedProtocol;
  String? get lastError;

  Future<List<String>> discoverAdapters();
  Future<void> connect(String deviceId);
  Future<void> disconnect();
  Future<List<String>> readStoredDtcs();
  Future<List<String>> readPendingDtcs();
  Future<List<String>> readPermanentDtcs();
  Future<void> clearDtcsConfirmed();
}

/// Default Phase 1 unconnected driver: never invents live values or fake DTCs.
class UnconnectedObdService implements ObdServiceInterface {
  @override
  ObdConnectionState get state => ObdConnectionState.disconnected;

  @override
  String? get connectedDeviceName => null;

  @override
  String? get detectedProtocol => null;

  @override
  String? get lastError => null;

  @override
  Future<List<String>> discoverAdapters() async => const [];

  @override
  Future<void> connect(String deviceId) async {
    throw UnsupportedError(
      'Real ELM327 Bluetooth Classic/BLE transport is scheduled for Phase 2.',
    );
  }

  @override
  Future<void> disconnect() async {}

  @override
  Future<List<String>> readStoredDtcs() async => const [];

  @override
  Future<List<String>> readPendingDtcs() async => const [];

  @override
  Future<List<String>> readPermanentDtcs() async => const [];

  @override
  Future<void> clearDtcsConfirmed() async {
    throw UnsupportedError(
      'No OBD2 adapter connected. Cannot send Mode 04 clear command.',
    );
  }
}

/// Standard OBD-II PID definitions (all readings explicitly unavailable until live).
const List<LivePidParameter> kStandardObdPids = [
  LivePidParameter(pidHex: '010C', key: 'rpm', labelEn: 'Engine RPM', labelAr: 'دورات المحرك', unit: 'rpm'),
  LivePidParameter(pidHex: '010D', key: 'speed', labelEn: 'Vehicle Speed', labelAr: 'سرعة السيارة', unit: 'km/h'),
  LivePidParameter(pidHex: '0105', key: 'ect', labelEn: 'Coolant Temp (ECT)', labelAr: 'حرارة سائل التبريد', unit: '°C'),
  LivePidParameter(pidHex: '010F', key: 'iat', labelEn: 'Intake Air Temp (IAT)', labelAr: 'حرارة هواء السحب', unit: '°C'),
  LivePidParameter(pidHex: '0110', key: 'maf', labelEn: 'Mass Air Flow (MAF)', labelAr: 'تدفق كتلة الهواء', unit: 'g/s'),
  LivePidParameter(pidHex: '010B', key: 'map', labelEn: 'Manifold Pressure (MAP)', labelAr: 'ضغط مشعب السحب', unit: 'kPa'),
  LivePidParameter(pidHex: '0106', key: 'stft', labelEn: 'Short Term Fuel Trim', labelAr: 'تعديل الوقود قصير المدى', unit: '%'),
  LivePidParameter(pidHex: '0107', key: 'ltft', labelEn: 'Long Term Fuel Trim', labelAr: 'تعديل الوقود طويل المدى', unit: '%'),
  LivePidParameter(pidHex: '0111', key: 'tps', labelEn: 'Throttle Position', labelAr: 'وضع الخانق', unit: '%'),
  LivePidParameter(pidHex: '0104', key: 'load', labelEn: 'Engine Load', labelAr: 'حمل المحرك', unit: '%'),
  LivePidParameter(pidHex: '0114', key: 'o2', labelEn: 'Oxygen Sensor B1S1', labelAr: 'حساس الأكسجين B1S1', unit: 'V'),
  LivePidParameter(pidHex: '010A', key: 'frp', labelEn: 'Fuel Pressure', labelAr: 'ضغط الوقود', unit: 'kPa'),
  LivePidParameter(pidHex: 'ATRV', key: 'voltage', labelEn: 'Battery Voltage', labelAr: 'جهد البطارية', unit: 'V'),
];
