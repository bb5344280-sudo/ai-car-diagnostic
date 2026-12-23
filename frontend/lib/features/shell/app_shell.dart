import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../state/app_state.dart';
import '../ai_diagnosis/ai_diagnosis_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../diagnostic_history/diagnostic_history_screen.dart';
import '../manual_diagnosis/manual_diagnosis_screen.dart';
import '../obd_scanner/obd_scanner_screen.dart';
import '../settings/settings_screen.dart';
import '../sound_analysis/sound_analysis_screen.dart';
import '../vehicle_database/vehicle_database_screen.dart';

class AppShell extends StatelessWidget {
  final AppState appState;

  const AppShell({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final selectedIndex = appState.selectedNavIndex;

    final items = [
      (icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard, label: l.tr('nav_dashboard')),
      (icon: Icons.bluetooth_searching_outlined, selectedIcon: Icons.bluetooth_connected, label: l.tr('nav_obd2')),
      (icon: Icons.assignment_outlined, selectedIcon: Icons.assignment, label: l.tr('nav_manual')),
      (icon: Icons.psychology_alt_outlined, selectedIcon: Icons.psychology_alt, label: l.tr('nav_ai')),
      (icon: Icons.graphic_eq_outlined, selectedIcon: Icons.graphic_eq, label: l.tr('nav_sound')),
      (icon: Icons.menu_book_outlined, selectedIcon: Icons.menu_book, label: l.tr('nav_vehicles')),
      (icon: Icons.history_outlined, selectedIcon: Icons.history, label: l.tr('nav_history')),
      (icon: Icons.settings_outlined, selectedIcon: Icons.settings, label: l.tr('nav_settings')),
    ];

    final pages = [
      DashboardScreen(appState: appState),
      ObdScannerScreen(appState: appState),
      ManualDiagnosisScreen(appState: appState),
      AiDiagnosisScreen(appState: appState),
      const SoundAnalysisScreen(),
      const VehicleDatabaseScreen(),
      DiagnosticHistoryScreen(appState: appState),
      SettingsScreen(appState: appState),
    ];

    final isWide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.car_repair, color: AppColors.accentCyan, size: 22),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                items[selectedIndex].label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              final next = appState.locale.languageCode == 'en'
                  ? const Locale('ar')
                  : const Locale('en');
              appState.setLocale(next);
            },
            icon: const Icon(Icons.language, size: 18, color: AppColors.accentCyan),
            label: Text(
              appState.locale.languageCode == 'en' ? 'عربي' : 'EN',
              style: const TextStyle(color: AppColors.accentCyan),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      drawer: isWide
          ? null
          : Drawer(
              backgroundColor: AppColors.surface,
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.car_repair,
                              color: AppColors.accentCyan, size: 26),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              l.tr('app_title'),
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (ctx, i) {
                          final selected = i == selectedIndex;
                          return ListTile(
                            selected: selected,
                            selectedColor: AppColors.accentCyan,
                            selectedTileColor:
                                AppColors.accentCyan.withValues(alpha: 0.1),
                            leading: Icon(selected
                                ? items[i].selectedIcon
                                : items[i].icon),
                            title: Text(items[i].label),
                            onTap: () {
                              appState.setNavIndex(i);
                              Navigator.of(ctx).pop();
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
      body: Row(
        children: [
          if (isWide)
            NavigationRail(
              extended: MediaQuery.of(context).size.width >= 1180,
              selectedIndex: selectedIndex,
              onDestinationSelected: appState.setNavIndex,
              destinations: items
                  .map(
                    (it) => NavigationRailDestination(
                      icon: Icon(it.icon),
                      selectedIcon: Icon(it.selectedIcon),
                      label: Text(it.label),
                    ),
                  )
                  .toList(),
            ),
          if (isWide) const VerticalDivider(width: 1),
          Expanded(
            child: IndexedStack(
              index: selectedIndex,
              children: pages,
            ),
          ),
        ],
      ),
    );
  }
}
