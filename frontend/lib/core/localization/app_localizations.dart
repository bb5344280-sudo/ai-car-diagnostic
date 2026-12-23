import 'package:flutter/widgets.dart';

/// Bilingual English (LTR) and Arabic (RTL) localization dictionary.
class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  bool get isArabic => locale.languageCode == 'ar';

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations(Locale('en'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String tr(String key) {
    final map = isArabic ? _ar : _en;
    return map[key] ?? _en[key] ?? key;
  }

  static const Map<String, String> _en = {
    'app_title': 'AI CAR DIAGNOSTIC',
    'app_subtitle': 'Professional Automotive Diagnostic Platform',
    'nav_dashboard': 'Dashboard',
    'nav_obd2': 'OBD2 Scanner',
    'nav_manual': 'Manual Diagnosis',
    'nav_ai': 'AI Diagnosis',
    'nav_sound': 'Sound Analysis',
    'nav_vehicles': 'Vehicle Database',
    'nav_history': 'Diagnostic History',
    'nav_settings': 'Settings',
    'status_disconnected': 'Disconnected',
    'status_no_live_data': 'No live data',
    'status_manual_only': 'Manual Entry',
    'status_awaiting_data': 'Awaiting session data',
    'connection_status': 'Adapter Connection',
    'selected_vehicle': 'Selected Vehicle',
    'last_session': 'Last Session',
    'active_dtcs': 'Active Fault Codes',
    'engine_health': 'Engine Health Overview',
    'quick_actions': 'Quick Diagnostic Actions',
    'no_sessions_yet': 'No diagnostic sessions saved yet.',
    'start_manual_diag': 'Start Manual Diagnosis',
    'open_obd_scanner': 'Open OBD2 Scanner',
    'open_ai_diag': 'AI Root Cause Engine',
    'open_sound_analysis': 'Engine Sound Analysis',
    'open_sensor_guides': 'Electrical Test Guides',
    'obd_phase_notice':
        'ELM327 Bluetooth Classic / BLE driver will be connected in Phase 2. Live PIDs never display fabricated values while disconnected.',
    'scan_adapters': 'Scan Adapters',
    'clear_dtcs': 'Clear DTCs',
    'confirm_clear_title': 'Confirm Clear DTCs (Mode \$04)',
    'confirm_clear_body':
        'Clearing diagnostic trouble codes resets readiness monitors and erases freeze-frame data. Only proceed after recording all fault information.',
    'cancel': 'Cancel',
    'confirm': 'Confirm',
    'live_parameters': 'Standard OBD-II Live Parameters',
    'dtc_codes_section': 'Stored / Pending / Permanent DTCs',
    'manual_intro':
        'Mode B — Enter vehicle details, fault codes, symptoms, and observed measurements to create an evidence-based diagnostic session.',
    'manufacturer': 'Manufacturer',
    'model': 'Model',
    'year': 'Year',
    'engine': 'Engine / Code',
    'fuel_type': 'Fuel Type',
    'displacement': 'Displacement',
    'complaint': 'Customer Complaint',
    'operating_conditions': 'Operating Conditions',
    'recent_repairs': 'Recent Repairs',
    'add_dtc': 'Add DTC Code (e.g. P0171)',
    'symptoms': 'Symptom Categories (multi-select)',
    'observed_reading': 'Add Observed Measurement (e.g. Battery Voltage)',
    'save_session': 'Save Diagnostic Session',
    'session_saved': 'Diagnostic session saved to history.',
    'ai_warning_banner':
        'Never diagnose a defective sensor from a fault code alone. Always distinguish sensor, wiring, connector, power, ground, ECU, mechanical, air leak, and fuel delivery faults.',
    'ai_manual_spec_note':
        'Exact manufacturer specifications are never fabricated. Always verify tolerances and pinouts against the OEM vehicle service manual.',
    'sound_disclaimer':
        'Acoustic analysis assists diagnosis but never identifies a failed component with certainty. Insufficient recordings are rejected rather than guessed.',
    'tab_manufacturers': 'Manufacturers',
    'tab_dtc_db': 'DTC Database',
    'tab_sensor_guides': 'Electrical Testing',
    'search_dtc_hint': 'Search code or description (e.g. P0171, lean, CAN)...',
    'generic_obd': 'Generic OBD-II',
    'oem_specific': 'Manufacturer-Specific',
    'language': 'Language',
    'backend_url': 'Backend API Base URL',
    'save_settings': 'Save Settings',
    'settings_saved': 'Settings updated.',
    'data_policy_title': 'Data Integrity & Security Policy',
  };

  static const Map<String, String> _ar = {
    'app_title': 'AI CAR DIAGNOSTIC',
    'app_subtitle': 'منصة تشخيص السيارات الاحترافية بالذكاء الاصطناعي',
    'nav_dashboard': 'لوحة التحكم',
    'nav_obd2': 'فاحص OBD2',
    'nav_manual': 'التشخيص اليدوي',
    'nav_ai': 'تشخيص AI',
    'nav_sound': 'تحليل صوت المحرك',
    'nav_vehicles': 'قاعدة المركبات',
    'nav_history': 'سجل التشخيص',
    'nav_settings': 'الإعدادات',
    'status_disconnected': 'غير متصل',
    'status_no_live_data': 'لا توجد بيانات حية',
    'status_manual_only': 'إدخال يدوي',
    'status_awaiting_data': 'بانتظار بيانات الجلسة',
    'connection_status': 'حالة اتصال المحول',
    'selected_vehicle': 'المركبة المختارة',
    'last_session': 'آخر جلسة تشخيص',
    'active_dtcs': 'أكواد الأعطال النشطة',
    'engine_health': 'ملخص حالة المحرك',
    'quick_actions': 'إجراءات التشخيص السريعة',
    'no_sessions_yet': 'لا توجد جلسات تشخيص محفوظة بعد.',
    'start_manual_diag': 'بدء التشخيص اليدوي',
    'open_obd_scanner': 'فتح فاحص OBD2',
    'open_ai_diag': 'محرك تحليل الأسباب الجذرية',
    'open_sound_analysis': 'تحليل صوت المحرك',
    'open_sensor_guides': 'أدلة الفحص الكهربائي',
    'obd_phase_notice':
        'سيتم ربط تعريف ELM327 Bluetooth Classic / BLE في المرحلة 2. لا يعرض التطبيق أي قراءات مصطنعة أثناء عدم الاتصال.',
    'scan_adapters': 'البحث عن المحولات',
    'clear_dtcs': 'مسح أكواد الأعطال',
    'confirm_clear_title': 'تأكيد مسح أكواد الأعطال (Mode \$04)',
    'confirm_clear_body':
        'مسح أكواد الأعطال يعيد ضبط مراقبات الجاهزية ويمحو بيانات Freeze Frame. لا تتابع إلا بعد حفظ جميع معلومات العطل.',
    'cancel': 'إلغاء',
    'confirm': 'تأكيد',
    'live_parameters': 'معاملات OBD-II الحية القياسية',
    'dtc_codes_section': 'أكواد الأعطال المخزنة / المعلقة / الدائمة',
    'manual_intro':
        'الوضع B — أدخل بيانات المركبة وأكواد الأعطال والأعراض والقراءات الملاحظة لإنشاء جلسة تشخيص مبنية على الأدلة.',
    'manufacturer': 'الشركة المصنعة',
    'model': 'الطراز',
    'year': 'سنة الصنع',
    'engine': 'المحرك / الكود',
    'fuel_type': 'نوع الوقود',
    'displacement': 'سعة المحرك',
    'complaint': 'شكوى العميل',
    'operating_conditions': 'ظروف التشغيل',
    'recent_repairs': 'الإصلاحات الأخيرة',
    'add_dtc': 'إضافة كود عطل (مثال: P0171)',
    'symptoms': 'فئات الأعراض (اختيار متعدد)',
    'observed_reading': 'إضافة قياس ملاحظ (مثال: جهد البطارية)',
    'save_session': 'حفظ جلسة التشخيص',
    'session_saved': 'تم حفظ جلسة التشخيص في السجل.',
    'ai_warning_banner':
        'لا تشخص حساساً تالفاً بناءً على كود العطل فقط. يجب التفريق دائماً بين الحساس والأسلاك والموصل والتغذية والأرضي وECU والمشاكل الميكانيكية وتسريب الهواء والوقود.',
    'ai_manual_spec_note':
        'لا يتم اختلاق مواصفات خاصة بالشركات المصنعة. تحقق دائماً من القيم وترتيب الأطراف في دليل الصيانة الأصلي.',
    'sound_disclaimer':
        'التحليل الصوتي يساعد في التشخيص ولا يحدد القطعة التالفة بيقين تام. يتم رفض التسجيلات غير الكافية بدلاً من التخمين.',
    'tab_manufacturers': 'الشركات المصنعة',
    'tab_dtc_db': 'قاعدة أكواد الأعطال',
    'tab_sensor_guides': 'الفحص الكهربائي',
    'search_dtc_hint': 'ابحث بالكود أو الوصف (مثال: P0171 أو CAN)...',
    'generic_obd': 'OBD-II قياسي',
    'oem_specific': 'خاص بالشركة المصنعة',
    'language': 'اللغة',
    'backend_url': 'رابط واجهة الخلفية (API)',
    'save_settings': 'حفظ الإعدادات',
    'settings_saved': 'تم تحديث الإعدادات.',
    'data_policy_title': 'سياسة نزاهة البيانات والأمان',
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
