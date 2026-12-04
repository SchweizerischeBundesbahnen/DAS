import 'dart:io';

import 'package:app/i18n/i18n.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:logger/component.dart';
import 'package:logging/logging.dart';

import 'test/additional_speed_restriction_modal_test.dart' as additional_speed_restriction_modal_tests;
import 'test/app_expiration_test.dart' as app_expiration_tests;
import 'test/app_link_test.dart' as app_link_tests;
import 'test/automatic_advancement_test.dart' as automatic_advancement_tests;
import 'test/brake_load_slip_test.dart' as brake_load_slip_tests;
import 'test/chronograph_test.dart' as chronograph_tests;
import 'test/close_journey_test.dart' as close_journey_tests;
import 'test/departure_process_test.dart' as departure_process_tests;
import 'test/external_links_test.dart' as external_links_tests;
import 'test/journey_customer_oriented_departure_test.dart' as journey_customer_oriented_departure_tests;
import 'test/journey_header_test.dart' as journey_header_tests;
import 'test/journey_notification_test.dart' as journey_notification_tests;
import 'test/journey_replacement_series_test.dart' as journey_replacement_series_tests;
import 'test/journey_search_overlay_test.dart' as journey_search_overlay_tests;
import 'test/journey_table_additional_speed_restriction_test.dart' as journey_table_additional_speed_restriction_tests;
import 'test/journey_table_advised_speeds_test.dart' as journey_table_advised_speeds_tests;
import 'test/journey_table_balise_level_crossing_test.dart' as journey_table_balise_level_crossing_tests;
import 'test/journey_table_brake_series_test.dart' as journey_table_brake_series_tests;
import 'test/journey_table_calculated_speed_test.dart' as journey_table_calculated_speed_tests;
import 'test/journey_table_collapsible_rows_test.dart' as journey_table_collapsible_rows_tests;
import 'test/journey_table_station_property_test.dart' as journey_table_station_property_tests;
import 'test/journey_table_test.dart' as journey_table_tests;
import 'test/journey_table_time_test.dart' as journey_table_time_tests;
import 'test/journey_table_track_equipment_test.dart' as journey_table_track_equipment_tests;
import 'test/journey_table_updates_test.dart' as journey_table_updates_tests;
import 'test/journey_validation_test.dart' as journey_validation_tests;
import 'test/location_permission_test.dart' as location_permission_tests;
import 'test/login_test.dart' as login_tests;
import 'test/manual_advancement_test.dart' as manual_advancement_tests;
import 'test/navigation_test.dart' as navigation_tests;
import 'test/personal_notes_test.dart' as personal_notes_tests;
import 'test/preload_test.dart' as preload_tests;
import 'test/reduced_journey_table_test.dart' as reduced_journey_table_tests;
import 'test/ru_indications_test.dart' as ru_indications_tests;
import 'test/service_point_modal_test.dart' as service_point_modal_tests;
import 'test/settings_test.dart' as settings_tests;
import 'test/short_term_changes_test.dart' as short_term_changes_tests;
import 'test/suspicious_segment_test.dart' as suspicious_segment_tests;
import 'test/tour_system_link_test.dart' as tour_system_link_test;
import 'test/train_search_test.dart' as train_search_tests;
import 'test/warnapp_test.dart' as warnapp_tests;

late AppLocalizations l10n;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Logger.root.level = Level.FINE;
  Logger.root.onRecord.listen(LogPrinter(appName: 'DAS IntegrationTests').call);

  setUpAll(() async {
    await _useFullyLivePolicyOnAndroidEmulator(binding);
  });

  tearDown(() async {
    await _delayOnAndroidEmulator();
  });

  location_permission_tests.main();
  additional_speed_restriction_modal_tests.main();
  automatic_advancement_tests.main();
  app_expiration_tests.main();
  app_link_tests.main();
  brake_load_slip_tests.main();
  chronograph_tests.main();
  close_journey_tests.main();
  departure_process_tests.main();
  journey_customer_oriented_departure_tests.main();
  journey_header_tests.main();
  journey_notification_tests.main();
  journey_table_additional_speed_restriction_tests.main();
  journey_table_balise_level_crossing_tests.main();
  journey_replacement_series_tests.main();
  journey_search_overlay_tests.main();
  journey_table_advised_speeds_tests.main();
  journey_table_brake_series_tests.main();
  journey_table_calculated_speed_tests.main();
  journey_table_collapsible_rows_tests.main();
  journey_table_station_property_tests.main();
  journey_table_updates_tests.main();
  journey_table_tests.main();
  journey_table_time_tests.main();
  journey_table_track_equipment_tests.main();
  journey_validation_tests.main();
  login_tests.main();
  manual_advancement_tests.main();
  navigation_tests.main();
  reduced_journey_table_tests.main();
  ru_indications_tests.main();
  personal_notes_tests.main();
  service_point_modal_tests.main();
  settings_tests.main();
  short_term_changes_tests.main();
  suspicious_segment_tests.main();
  train_search_tests.main();
  warnapp_tests.main();

  preload_tests.main();
  tour_system_link_test.main();
  external_links_tests.main();
}

/// delay can improve stability on Android emulator
Future<void> _delayOnAndroidEmulator() async {
  if (await _isAndroidEmulator()) {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}

Future<void> _useFullyLivePolicyOnAndroidEmulator(TestWidgetsFlutterBinding binding) async {
  if (binding is LiveTestWidgetsFlutterBinding && await _isAndroidEmulator()) {
    binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  }
}

Future<bool> _isAndroidEmulator() async {
  if (Platform.isAndroid) {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    return !androidInfo.isPhysicalDevice;
  }
  return false;
}
