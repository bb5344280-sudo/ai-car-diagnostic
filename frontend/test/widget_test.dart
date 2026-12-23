import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ai_car_diagnostic/app.dart';
import 'package:ai_car_diagnostic/data/models/diagnostic_models.dart';
import 'package:ai_car_diagnostic/data/services/obd_service_interface.dart';
import 'package:ai_car_diagnostic/state/app_state.dart';

void main() {
  testWidgets('Dashboard renders and switches between EN (LTR) and AR (RTL)',
      (WidgetTester tester) async {
    final state = AppState();
    await tester.pumpWidget(AiCarDiagnosticApp(appState: state));
    await tester.pumpAndSettle();

    expect(find.text('AI CAR DIAGNOSTIC'), findsWidgets);
    expect(find.text('Disconnected'), findsWidgets);

    // Switch to Arabic via top bar language toggle
    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();

    expect(state.locale.languageCode, 'ar');
    final dir = Directionality.of(tester.element(find.text('لوحة التحكم').first));
    expect(dir, TextDirection.rtl);
  });

  test('Standard OBD PIDs never contain fabricated live readings', () {
    for (final pid in kStandardObdPids) {
      expect(pid.value, isNull);
      expect(pid.source, DataSourceType.unavailable);
    }
  });
}
