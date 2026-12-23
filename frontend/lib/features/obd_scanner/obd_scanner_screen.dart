import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/services/obd_service_interface.dart';
import '../../state/app_state.dart';

class ObdScannerScreen extends StatefulWidget {
  final AppState appState;

  const ObdScannerScreen({super.key, required this.appState});

  @override
  State<ObdScannerScreen> createState() => _ObdScannerScreenState();
}

class _ObdScannerScreenState extends State<ObdScannerScreen> {
  String _statusLog = 'Adapter idle — waiting for Phase 2 ELM327 Bluetooth Classic / BLE driver.';

  Future<void> _onScanPressed() async {
    final devices = await widget.appState.obdService.discoverAdapters();
    if (!mounted) return;
    setState(() {
      _statusLog = devices.isEmpty
          ? '0 adapters discovered. Connect an ELM327 adapter once Bluetooth driver is enabled in Phase 2.'
          : 'Found ${devices.length} adapter(s).';
    });
  }

  Future<void> _onClearDtcsPressed() async {
    final l = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(l.tr('confirm_clear_title')),
        content: Text(l.tr('confirm_clear_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l.tr('cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l.tr('confirm')),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      await widget.appState.obdService.clearDtcsConfirmed();
    } on UnsupportedError catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Adapter not connected.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: l.tr('nav_obd2'),
            subtitle: 'ELM327 • Bluetooth Classic / BLE • SAE J1979',
            trailing: StatusBadge(
              label: l.tr('status_disconnected'),
              color: AppColors.warning,
              icon: Icons.usb_off,
            ),
          ),
          const SizedBox(height: 14),
          InfoBanner(
            text: l.tr('obd_phase_notice'),
            color: AppColors.warning,
            icon: Icons.verified_user_outlined,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _onScanPressed,
                        icon: const Icon(Icons.bluetooth_searching),
                        label: Text(l.tr('scan_adapters')),
                      ),
                      OutlinedButton.icon(
                        onPressed: _onClearDtcsPressed,
                        icon: const Icon(Icons.delete_forever_outlined,
                            color: AppColors.danger),
                        label: Text(
                          l.tr('clear_dtcs'),
                          style: const TextStyle(color: AppColors.danger),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.surfaceBorder),
                    ),
                    child: Text(
                      _statusLog,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(
            title: l.tr('dtc_codes_section'),
            subtitle: 'Stored (Mode \$03) • Pending (Mode \$07) • Permanent (Mode \$0A)',
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: AppColors.textMuted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${l.tr('status_no_live_data')} — Connect an ELM327 adapter to query ECU DTCs and Freeze Frame (Mode \$02).',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(
            title: l.tr('live_parameters'),
            subtitle: 'Zero fabricated readings — all PIDs clearly marked unavailable while disconnected',
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 900
                  ? 4
                  : constraints.maxWidth >= 560
                      ? 2
                      : 1;
              const spacing = 10.0;
              final width = (constraints.maxWidth - (cols - 1) * spacing) / cols;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: kStandardObdPids.map((pid) {
                  return SizedBox(
                    width: width,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  l.isArabic ? pid.labelAr : pid.labelEn,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  pid.pidHex,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontFamily: 'monospace',
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              pid.value == null ? '— ${pid.unit}' : '${pid.value} ${pid.unit}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l.tr('status_no_live_data'),
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.warning,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
