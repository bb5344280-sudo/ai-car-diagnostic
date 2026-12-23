import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/models/diagnostic_models.dart';
import '../../state/app_state.dart';

class DiagnosticHistoryScreen extends StatelessWidget {
  final AppState appState;

  const DiagnosticHistoryScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final sessions = appState.sessions;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: l.tr('nav_history'),
            subtitle: '${sessions.length} saved session(s) • PDF export in Phase 6',
          ),
          const SizedBox(height: 14),
          Expanded(
            child: sessions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.history_toggle_off,
                            size: 48, color: AppColors.textMuted),
                        const SizedBox(height: 12),
                        Text(
                          l.tr('no_sessions_yet'),
                          style:
                              const TextStyle(color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: () => appState.setNavIndex(2),
                          icon: const Icon(Icons.add),
                          label: Text(l.tr('start_manual_diag')),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    itemCount: sessions.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final s = sessions[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  s.vehicle.displayName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                              StatusBadge(
                                label: s.mode == DiagnosticMode.obd2
                                    ? 'OBD2'
                                    : l.tr('status_manual_only'),
                                color: AppColors.accentCyan,
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (s.customerComplaint.isNotEmpty)
                                  Text(s.customerComplaint),
                                const SizedBox(height: 4),
                                Text(
                                  'DTCs: ${s.dtcCodes.isEmpty ? "None" : s.dtcCodes.join(", ")} • Symptoms: ${s.symptomKeys.length}',
                                  style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                          trailing: IconButton(
                            tooltip: 'Delete',
                            icon: const Icon(Icons.delete_outline,
                                color: AppColors.danger),
                            onPressed: () => appState.deleteSession(s.id),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
