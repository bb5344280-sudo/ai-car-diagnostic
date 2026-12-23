import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../state/app_state.dart';

class AiDiagnosisScreen extends StatelessWidget {
  final AppState appState;

  const AiDiagnosisScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final session = appState.latestSession;

    final sections = [
      ('A', 'Problem Summary', session == null
          ? 'No active diagnostic session. Create a Manual Diagnosis session or connect OBD2 (Phase 2).'
          : '${session.vehicle.displayName} — ${session.customerComplaint.isEmpty ? "Complaint not entered" : session.customerComplaint} (${session.dtcCodes.length} DTCs, ${session.symptomKeys.length} symptoms).'),
      ('B', 'Possible Root Causes (Ranked)', 'Backend AI reasoning pipeline activates in Phase 4. Root causes will be ranked strictly using supporting vs contradicting evidence.'),
      ('C', 'Technical Explanation', 'Each suspected fault will distinguish sensor defect, wiring fault, connector issue, power supply, grounding, ECU, mechanical, air leak, and fuel delivery.'),
      ('D', 'Supporting Evidence', session == null ? 'Awaiting input.' : 'DTCs: ${session.dtcCodes.isEmpty ? "None" : session.dtcCodes.join(", ")} | Readings: ${session.observedReadings.isEmpty ? "None" : session.observedReadings.entries.map((e) => "${e.key}=${e.value}").join(", ")}'),
      ('E', 'Contradicting Evidence', 'Populated in Phase 4 after cross-checking live PIDs and manual measurements.'),
      ('F', 'Recommended Tests', 'Multimeter, smoke test, fuel pressure, and oscilloscope procedures aligned to symptoms and DTCs.'),
      ('G', 'Expected Measurement Results', l.tr('ai_manual_spec_note')),
      ('H', 'Wiring & Connector Checks', 'Check power supply, loaded ground voltage drop, terminal fretting, and harness wiggle tests.'),
      ('I', 'Final Diagnostic Conclusion', 'Withheld until sufficient verified test evidence exists.'),
      ('J', 'Repair Recommendations', 'Issued only after confirming root cause — never from a fault code alone.'),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: l.tr('nav_ai'),
            subtitle: 'Structured Evidence-Based Reasoning (Sections A–J)',
            trailing: const StatusBadge(
              label: 'Phase 4 API',
              color: AppColors.primaryLight,
              icon: Icons.cloud_outlined,
            ),
          ),
          const SizedBox(height: 12),
          InfoBanner(
            text: l.tr('ai_warning_banner'),
            color: AppColors.warning,
            icon: Icons.shield_outlined,
          ),
          const SizedBox(height: 10),
          InfoBanner(
            text: l.tr('ai_manual_spec_note'),
            color: AppColors.accentCyan,
            icon: Icons.menu_book_outlined,
          ),
          const SizedBox(height: 16),
          ...sections.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          item.$1,
                          style: const TextStyle(
                            color: AppColors.accentCyan,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.$2,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.$3,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
