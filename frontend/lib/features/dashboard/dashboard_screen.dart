import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/models/diagnostic_models.dart';
import '../../state/app_state.dart';

class DashboardScreen extends StatelessWidget {
  final AppState appState;

  const DashboardScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final latest = appState.latestSession;
    final activeDtcCount = latest?.dtcCodes.length ?? 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: l.tr('app_title'),
            subtitle: l.tr('app_subtitle'),
            trailing: StatusBadge(
              label: l.tr('status_disconnected'),
              color: AppColors.warning,
              icon: Icons.bluetooth_disabled,
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 900
                  ? 4
                  : constraints.maxWidth >= 560
                      ? 2
                      : 1;
              const spacing = 12.0;
              final cardWidth =
                  (constraints.maxWidth - (columns - 1) * spacing) / columns;

              final cards = [
                _StatCard(
                  icon: Icons.bluetooth_connected,
                  accent: AppColors.warning,
                  title: l.tr('connection_status'),
                  value: l.tr('status_disconnected'),
                  subtitle: 'ELM327 • Mode A',
                ),
                _StatCard(
                  icon: Icons.directions_car_filled,
                  accent: AppColors.accentCyan,
                  title: l.tr('selected_vehicle'),
                  value: appState.selectedVehicle.displayName,
                  subtitle:
                      '${appState.selectedVehicle.fuelType} ${appState.selectedVehicle.displacement}'.trim(),
                ),
                _StatCard(
                  icon: Icons.warning_amber_rounded,
                  accent: activeDtcCount > 0
                      ? AppColors.danger
                      : AppColors.neutral,
                  title: l.tr('active_dtcs'),
                  value: latest == null ? '—' : '$activeDtcCount',
                  subtitle: latest == null
                      ? l.tr('status_awaiting_data')
                      : l.tr('status_manual_only'),
                ),
                _StatCard(
                  icon: Icons.monitor_heart_outlined,
                  accent: latest == null
                      ? AppColors.neutral
                      : AppColors.primaryLight,
                  title: l.tr('engine_health'),
                  value: latest == null
                      ? l.tr('status_awaiting_data')
                      : '${latest.symptomKeys.length} symptoms logged',
                  subtitle: latest == null
                      ? l.tr('no_sessions_yet')
                      : latest.vehicle.displayName,
                ),
              ];

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: cards
                    .map((c) => SizedBox(width: cardWidth, child: c))
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 22),
          SectionHeader(title: l.tr('quick_actions')),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ElevatedButton.icon(
                onPressed: () => appState.setNavIndex(2),
                icon: const Icon(Icons.assignment_add),
                label: Text(l.tr('start_manual_diag')),
              ),
              OutlinedButton.icon(
                onPressed: () => appState.setNavIndex(1),
                icon: const Icon(Icons.bluetooth_searching),
                label: Text(l.tr('open_obd_scanner')),
              ),
              OutlinedButton.icon(
                onPressed: () => appState.setNavIndex(3),
                icon: const Icon(Icons.psychology_alt_outlined),
                label: Text(l.tr('open_ai_diag')),
              ),
              OutlinedButton.icon(
                onPressed: () => appState.setNavIndex(4),
                icon: const Icon(Icons.graphic_eq),
                label: Text(l.tr('open_sound_analysis')),
              ),
              OutlinedButton.icon(
                onPressed: () => appState.setNavIndex(5),
                icon: const Icon(Icons.electrical_services),
                label: Text(l.tr('open_sensor_guides')),
              ),
            ],
          ),
          const SizedBox(height: 22),
          SectionHeader(title: l.tr('last_session')),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: latest == null
                  ? Row(
                      children: [
                        const Icon(Icons.folder_open,
                            color: AppColors.textMuted, size: 28),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            l.tr('no_sessions_yet'),
                            style:
                                const TextStyle(color: AppColors.textSecondary),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              latest.vehicle.displayName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            StatusBadge(
                              label: latest.mode == DiagnosticMode.obd2
                                  ? 'OBD2'
                                  : l.tr('status_manual_only'),
                              color: AppColors.accentCyan,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (latest.customerComplaint.isNotEmpty)
                          Text(
                            latest.customerComplaint,
                            style:
                                const TextStyle(color: AppColors.textSecondary),
                          ),
                        if (latest.dtcCodes.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: latest.dtcCodes
                                .map((code) => StatusBadge(
                                      label: code,
                                      color: AppColors.danger,
                                    ))
                                .toList(),
                          ),
                        ],
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final String title;
  final String value;
  final String subtitle;

  const _StatCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
