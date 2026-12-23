import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/seed/reference_catalog.dart';

class VehicleDatabaseScreen extends StatefulWidget {
  const VehicleDatabaseScreen({super.key});

  @override
  State<VehicleDatabaseScreen> createState() => _VehicleDatabaseScreenState();
}

class _VehicleDatabaseScreenState extends State<VehicleDatabaseScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  String _dtcQuery = '';
  String _dtcCategory = 'ALL';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Column(
      children: [
        Container(
          color: AppColors.surface,
          child: TabBar(
            controller: _tabController,
            indicatorColor: AppColors.accentCyan,
            labelColor: AppColors.accentCyan,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: [
              Tab(text: l.tr('tab_manufacturers')),
              Tab(text: l.tr('tab_dtc_db')),
              Tab(text: l.tr('tab_sensor_guides')),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildManufacturersTab(),
              _buildDtcTab(l),
              _buildSensorGuidesTab(l),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildManufacturersTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const InfoBanner(
          text:
              'Scalable schema organized by Manufacturer → Model → Generation → Year → Engine Code → Fuel/Emission System. No invented specifications are stored.',
          color: AppColors.accentCyan,
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: kVehicleManufacturers.map((m) {
            return SizedBox(
              width: 210,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const Icon(Icons.directions_car,
                          color: AppColors.primaryLight),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              m['name']!,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              m['region']!,
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDtcTab(AppLocalizations l) {
    final q = _dtcQuery.trim().toLowerCase();
    final filtered = kDtcCatalog.where((d) {
      if (_dtcCategory != 'ALL' && d.category != _dtcCategory) return false;
      if (q.isEmpty) return true;
      return d.code.toLowerCase().contains(q) ||
          d.descriptionEn.toLowerCase().contains(q) ||
          d.descriptionAr.toLowerCase().contains(q) ||
          d.systemEn.toLowerCase().contains(q);
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: l.tr('search_dtc_hint'),
          ),
          onChanged: (v) => setState(() => _dtcQuery = v),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: ['ALL', 'P', 'B', 'C', 'U'].map((cat) {
            return ChoiceChip(
              label: Text(cat),
              selected: _dtcCategory == cat,
              onSelected: (_) => setState(() => _dtcCategory = cat),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        ...filtered.map((dtc) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ExpansionTile(
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                childrenPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                title: Row(
                  children: [
                    Text(
                      dtc.code,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w800,
                        color: AppColors.accentCyan,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l.isArabic ? dtc.descriptionAr : dtc.descriptionEn,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Row(
                    children: [
                      StatusBadge(
                        label: dtc.isGeneric
                            ? l.tr('generic_obd')
                            : l.tr('oem_specific'),
                        color: dtc.isGeneric
                            ? AppColors.success
                            : AppColors.warning,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l.isArabic ? dtc.systemAr : dtc.systemEn,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                children: [
                  _bulletBlock('Typical Causes', dtc.typicalCauses),
                  const SizedBox(height: 8),
                  _bulletBlock('Recommended Verification Tests', dtc.verificationTests),
                  if (dtc.relatedCodes.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Related: ${dtc.relatedCodes.join(", ")}',
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 12),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSensorGuidesTab(AppLocalizations l) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const InfoBanner(
          text:
              'Supports 2-pin, 3-pin, 4-pin, and 5-pin sensors. Never assume a universal pinout — verify pin assignments using vehicle-specific OEM documentation.',
          color: AppColors.warning,
          icon: Icons.electrical_services,
        ),
        const SizedBox(height: 14),
        ...kSensorTestingGuides.map((g) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ExpansionTile(
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                childrenPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                title: Row(
                  children: [
                    StatusBadge(label: g.code, color: AppColors.primaryLight),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l.isArabic ? g.nameAr : g.nameEn,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    g.supportedPinConfigs,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                ),
                children: [
                  _kvRow('Function', l.isArabic ? g.functionAr : g.functionEn),
                  _kvRow('Principle', l.isArabic ? g.principleAr : g.principleEn),
                  _kvRow('Pinout Verification', l.isArabic ? g.pinoutNoteAr : g.pinoutNoteEn),
                  _kvRow('Power / Ground / Signal', g.powerGroundSignalEn),
                  _kvRow('Multimeter Procedure', g.multimeterProcedureEn),
                  _kvRow('Oscilloscope Procedure', g.oscilloscopeProcedureEn),
                  _kvRow('Wiring Fault Check', g.wiringDiagnosisEn),
                  _kvRow('Failure Confirmation', g.confirmationEn),
                  _bulletBlock('Common Mistakes', g.commonMistakes),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _kvRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
                color: AppColors.accentCyan,
                fontSize: 12,
                fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style:
                const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _bulletBlock(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
              color: AppColors.accentCyan,
              fontSize: 12,
              fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        ...items.map(
          (i) => Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(
              '• $i',
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 13),
            ),
          ),
        ),
      ],
    );
  }
}
