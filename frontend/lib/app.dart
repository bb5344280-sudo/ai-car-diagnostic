import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/localization/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/app_shell.dart';
import 'state/app_state.dart';

class AiCarDiagnosticApp extends StatelessWidget {
  final AppState appState;

  const AiCarDiagnosticApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'AI CAR DIAGNOSTIC',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme(),
          locale: appState.locale,
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: AppShell(appState: appState),
        );
      },
    );
  }
}
