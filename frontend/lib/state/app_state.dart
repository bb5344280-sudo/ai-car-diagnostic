import 'package:flutter/material.dart';
import '../data/models/diagnostic_models.dart';
import '../data/services/obd_service_interface.dart';

/// Lightweight centralized state controller for Phase 1.
class AppState extends ChangeNotifier {
  Locale _locale = const Locale('en');
  int _selectedNavIndex = 0;
  VehicleProfile _selectedVehicle = const VehicleProfile(
    manufacturer: 'Toyota',
    model: 'Corolla',
    year: 2020,
    engine: '',
    fuelType: 'Petrol',
    displacement: '1.6L',
  );
  String _backendBaseUrl = 'http://localhost:8000';
  final ObdServiceInterface obdService = UnconnectedObdService();
  final List<DiagnosticSession> _sessions = [];

  Locale get locale => _locale;
  int get selectedNavIndex => _selectedNavIndex;
  VehicleProfile get selectedVehicle => _selectedVehicle;
  String get backendBaseUrl => _backendBaseUrl;
  List<DiagnosticSession> get sessions => List.unmodifiable(_sessions);
  DiagnosticSession? get latestSession =>
      _sessions.isEmpty ? null : _sessions.first;

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }

  void setNavIndex(int index) {
    if (_selectedNavIndex == index) return;
    _selectedNavIndex = index;
    notifyListeners();
  }

  void selectVehicle(VehicleProfile vehicle) {
    _selectedVehicle = vehicle;
    notifyListeners();
  }

  void setBackendBaseUrl(String url) {
    _backendBaseUrl = url.trim();
    notifyListeners();
  }

  void addSession(DiagnosticSession session) {
    _sessions.insert(0, session);
    _selectedVehicle = session.vehicle;
    notifyListeners();
  }

  void deleteSession(String id) {
    _sessions.removeWhere((s) => s.id == id);
    notifyListeners();
  }
}
