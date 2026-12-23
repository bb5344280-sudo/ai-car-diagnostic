import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/models/diagnostic_models.dart';
import '../../data/seed/reference_catalog.dart';
import '../../state/app_state.dart';

class ManualDiagnosisScreen extends StatefulWidget {
  final AppState appState;

  const ManualDiagnosisScreen({super.key, required this.appState});

  @override
  State<ManualDiagnosisScreen> createState() => _ManualDiagnosisScreenState();
}

class _ManualDiagnosisScreenState extends State<ManualDiagnosisScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _manufacturer;
  late final TextEditingController _modelCtrl;
  late final TextEditingController _yearCtrl;
  late final TextEditingController _engineCtrl;
  late String _fuelType;
  late final TextEditingController _displacementCtrl;
  final _complaintCtrl = TextEditingController();
  final _conditionsCtrl = TextEditingController();
  final _repairsCtrl = TextEditingController();
  final _dtcInputCtrl = TextEditingController();
  final _readingKeyCtrl = TextEditingController();
  final _readingValCtrl = TextEditingController();

  final List<String> _dtcCodes = [];
  final Set<String> _selectedSymptoms = {};
  final Map<String, String> _observedReadings = {};

  @override
  void initState() {
    super.initState();
    final v = widget.appState.selectedVehicle;
    _manufacturer = v.manufacturer;
    _modelCtrl = TextEditingController(text: v.model);
    _yearCtrl = TextEditingController(text: v.year.toString());
    _engineCtrl = TextEditingController(text: v.engine);
    _fuelType = v.fuelType;
    _displacementCtrl = TextEditingController(text: v.displacement);
  }

  @override
  void dispose() {
    _modelCtrl.dispose();
    _yearCtrl.dispose();
    _engineCtrl.dispose();
    _displacementCtrl.dispose();
    _complaintCtrl.dispose();
    _conditionsCtrl.dispose();
    _repairsCtrl.dispose();
    _dtcInputCtrl.dispose();
    _readingKeyCtrl.dispose();
    _readingValCtrl.dispose();
    super.dispose();
  }

  void _addDtc() {
    final code = _dtcInputCtrl.text.trim().toUpperCase();
    if (code.isEmpty || _dtcCodes.contains(code)) return;
    setState(() {
      _dtcCodes.add(code);
      _dtcInputCtrl.clear();
    });
  }

  void _addReading() {
    final k = _readingKeyCtrl.text.trim();
    final v = _readingValCtrl.text.trim();
    if (k.isEmpty || v.isEmpty) return;
    setState(() {
      _observedReadings[k] = v;
      _readingKeyCtrl.clear();
      _readingValCtrl.clear();
    });
  }

  void _saveSession() {
    if (!_formKey.currentState!.validate()) return;
    final l = AppLocalizations.of(context);
    final year = int.tryParse(_yearCtrl.text.trim()) ?? 2020;

    final session = DiagnosticSession(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      mode: DiagnosticMode.manual,
      vehicle: VehicleProfile(
        manufacturer: _manufacturer,
        model: _modelCtrl.text.trim(),
        year: year,
        engine: _engineCtrl.text.trim(),
        fuelType: _fuelType,
        displacement: _displacementCtrl.text.trim(),
      ),
      dtcCodes: List.from(_dtcCodes),
      customerComplaint: _complaintCtrl.text.trim(),
      symptomKeys: _selectedSymptoms.toList(),
      operatingConditions: _conditionsCtrl.text.trim(),
      recentRepairs: _repairsCtrl.text.trim(),
      observedReadings: Map.from(_observedReadings),
      dataSource: DataSourceType.manual,
    );

    widget.appState.addSession(session);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.success,
        content: Text(l.tr('session_saved')),
      ),
    );
    widget.appState.setNavIndex(3); // Navigate to AI Diagnosis preview
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: l.tr('nav_manual'),
              subtitle: l.tr('status_manual_only'),
            ),
            const SizedBox(height: 12),
            InfoBanner(text: l.tr('manual_intro')),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: 220,
                          child: DropdownButtonFormField<String>(
                            initialValue: _manufacturer,
                            decoration: InputDecoration(
                                labelText: l.tr('manufacturer')),
                            items: kVehicleManufacturers
                                .map((m) => DropdownMenuItem(
                                      value: m['name'],
                                      child: Text(m['name']!),
                                    ))
                                .toList(),
                            onChanged: (v) {
                              if (v != null) setState(() => _manufacturer = v);
                            },
                          ),
                        ),
                        SizedBox(
                          width: 220,
                          child: TextFormField(
                            controller: _modelCtrl,
                            decoration:
                                InputDecoration(labelText: l.tr('model')),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Required'
                                : null,
                          ),
                        ),
                        SizedBox(
                          width: 140,
                          child: TextFormField(
                            controller: _yearCtrl,
                            keyboardType: TextInputType.number,
                            decoration:
                                InputDecoration(labelText: l.tr('year')),
                            validator: (v) {
                              final y = int.tryParse(v?.trim() ?? '');
                              if (y == null || y < 1980 || y > 2030) {
                                return '1980-2030';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(
                          width: 200,
                          child: TextFormField(
                            controller: _engineCtrl,
                            decoration:
                                InputDecoration(labelText: l.tr('engine')),
                          ),
                        ),
                        SizedBox(
                          width: 180,
                          child: DropdownButtonFormField<String>(
                            initialValue: _fuelType,
                            decoration:
                                InputDecoration(labelText: l.tr('fuel_type')),
                            items: const [
                              DropdownMenuItem(
                                  value: 'Petrol', child: Text('Petrol')),
                              DropdownMenuItem(
                                  value: 'Diesel', child: Text('Diesel')),
                              DropdownMenuItem(
                                  value: 'Hybrid', child: Text('Hybrid')),
                              DropdownMenuItem(
                                  value: 'LPG', child: Text('LPG')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _fuelType = v);
                            },
                          ),
                        ),
                        SizedBox(
                          width: 140,
                          child: TextFormField(
                            controller: _displacementCtrl,
                            decoration: InputDecoration(
                                labelText: l.tr('displacement')),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.tr('symptoms'),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: kSymptomCategories.map((s) {
                        final key = s['key']!;
                        final selected = _selectedSymptoms.contains(key);
                        return FilterChip(
                          label: Text(l.isArabic ? s['ar']! : s['en']!),
                          selected: selected,
                          onSelected: (val) {
                            setState(() {
                              if (val) {
                                _selectedSymptoms.add(key);
                              } else {
                                _selectedSymptoms.remove(key);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _dtcInputCtrl,
                            decoration:
                                InputDecoration(labelText: l.tr('add_dtc')),
                            onSubmitted: (_) => _addDtc(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: _addDtc,
                          child: const Text('+ DTC'),
                        ),
                      ],
                    ),
                    if (_dtcCodes.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: _dtcCodes
                            .map((c) => Chip(
                                  label: Text(c),
                                  onDeleted: () =>
                                      setState(() => _dtcCodes.remove(c)),
                                ))
                            .toList(),
                      ),
                    ],
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _complaintCtrl,
                      maxLines: 2,
                      decoration: InputDecoration(labelText: l.tr('complaint')),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _conditionsCtrl,
                      decoration: InputDecoration(
                          labelText: l.tr('operating_conditions')),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _repairsCtrl,
                      decoration:
                          InputDecoration(labelText: l.tr('recent_repairs')),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _readingKeyCtrl,
                            decoration: InputDecoration(
                                labelText: l.tr('observed_reading')),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 140,
                          child: TextField(
                            controller: _readingValCtrl,
                            decoration: const InputDecoration(
                                labelText: 'Value + Unit'),
                            onSubmitted: (_) => _addReading(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: _addReading,
                          child: const Text('+'),
                        ),
                      ],
                    ),
                    if (_observedReadings.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: _observedReadings.entries
                            .map((e) => Chip(
                                  label: Text('${e.key}: ${e.value}'),
                                  onDeleted: () => setState(
                                      () => _observedReadings.remove(e.key)),
                                ))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: _saveSession,
              icon: const Icon(Icons.save_outlined),
              label: Text(l.tr('save_session')),
            ),
          ],
        ),
      ),
    );
  }
}
