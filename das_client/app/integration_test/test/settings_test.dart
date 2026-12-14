import 'package:app/model/font_size.dart';
import 'package:app/pages/settings/settings_page.dart';
import 'package:app/widgets/company_selection/widgets/select_company_input.dart';
import 'package:app/widgets/company_selection/widgets/select_company_modal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

import '../app_test.dart';
import '../integration/integration_test_app.dart';
import '../mocks/mock_settings_repository.dart';
import '../util/test_utils.dart';

void main() {
  testWidgets('settings_whenOpened_thenShowsHeaderInformation|asZ1tS4kU7Nf5OXr8iPr|tests:427', (tester) async {
    await IntegrationTestApp.start(tester);
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

    expect(find.text('Integration Tester'), findsAny);
    expect(find.text('tester@testeee.com'), findsAny);
  });

  testWidgets('settings_whenCompanySelectedAndUnselected_thenDisplaysSelection|O7WL0FgVcL2yp91SBkO3|tests:427', (
    tester,
  ) async {
    await IntegrationTestApp.start(tester);
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

    // check initial company is empty
    expect(find.text(l10n.p_train_selection_company_description), findsNWidgets(2));

    await tapElement(tester, find.byWidgetPredicate((it) => it is SelectCompanyInput));

    // select 3 companies
    await tapElement(tester, find.text(companyBLSI.shortName).first);
    await tapElement(tester, find.text(companyBLSC.shortName).first);
    await tapElement(tester, find.text(companyDB.shortName).first);

    await _confirmSelection(tester);
    await tester.pumpAndSettle(Duration(seconds: 1));

    // check that selected companies are shown in profile in alphabetical order
    final evuText = '${companyBLSC.shortName}, ${companyBLSI.shortName}, ${companyDB.shortName}';
    expect(find.text(evuText), findsOneWidget);

    // unselect BLSC
    await tapElement(tester, find.text(evuText));
    await tapElement(tester, find.text(companyBLSC.shortName).first);

    await _confirmSelection(tester);

    final evuText2 = '${companyBLSI.shortName}, ${companyDB.shortName}';
    expect(find.text(evuText2), findsOneWidget);
  });

  testWidgets('settings_whenTourSystemSelected_thenDisplaysSelection|Vg694p8aplw0hptHokay|tests:427', (tester) async {
    await IntegrationTestApp.start(tester);
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

    // check initial tour system is empty
    expect(find.text(l10n.w_user_tour_system_selection_label), findsNWidgets(2));

    // Select tour system
    await tapElement(tester, find.byWidgetPredicate((it) => it is SBBDropdown));
    await tapElement(tester, find.text(l10n.c_tour_system_rail_cube).first);
    expect(find.text(l10n.c_tour_system_rail_cube), findsOne);

    // select second tour system
    await tapElement(tester, find.byWidgetPredicate((it) => it is SBBDropdown));
    await tapElement(tester, find.text(l10n.c_tour_system_bls_ivu).first);
    expect(find.text(l10n.c_tour_system_bls_ivu), findsOne);
  });

  testWidgets('settings_whenDecisiveGradientDisabled_thenHidesGradients|dnFjNfPHHPUOOjuVfnrE|tests:583', (
    tester,
  ) async {
    await IntegrationTestApp.start(tester);
    await loadJourney(tester, trainNumber: 'T9999M');

    // check km, up and down gradients are shown
    expect(find.text('km'), findsOneWidget);
    expect(find.text('+'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);

    // Navigate to settings page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

    final gradientSwitchFinder = find.byKey(SettingsPage.decisiveGradientSwitchKey);
    var gradientSwitch = tester.widget(gradientSwitchFinder) as SBBSwitchListItemBoxed;
    expect(gradientSwitch.value, true);

    // disable decisive gradient setting
    await tapElement(tester, find.text(l10n.p_settings_page_decisive_gradient_show_setting));

    // refresh switch
    gradientSwitch = tester.widget(gradientSwitchFinder) as SBBSwitchListItemBoxed;
    expect(gradientSwitch.value, false);

    // Navigate back to fahrordnung page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_journey_title));

    // check km is shown, up and down gradients are hidden
    expect(find.text('km'), findsOneWidget);
    expect(find.text('+'), findsNothing);
    expect(find.text('-'), findsNothing);

    await disconnect(tester);
  });

  testWidgets('settings_whenKmHeaderClickedWithGradientHidden_thenTogglesDisplay|ldW7fZGpdN3zYtjjtDUA|tests:583', (
    tester,
  ) async {
    await IntegrationTestApp.start(tester);

    // Navigate to settings page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

    // disable decisive gradient setting
    await tapElement(tester, find.text(l10n.p_settings_page_decisive_gradient_show_setting));

    // Navigate back to fahrordnung page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_journey_title));

    await loadJourney(tester, trainNumber: 'T9999M');

    // check km is shown, up and down gradients are hidden
    expect(find.text(l10n.p_journey_table_kilometre_label), findsOneWidget);
    expect(find.text('+'), findsNothing);
    expect(find.text('-'), findsNothing);

    // click on km header
    await tapElement(tester, find.text(l10n.p_journey_table_kilometre_label));

    // check km is hidden, up and down gradients are shown
    expect(find.text(l10n.p_journey_table_kilometre_label), findsNothing);
    expect(find.text('+'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);

    // click on gradient up header
    await tapElement(tester, find.text('+'));

    // check km is shown, up and down gradients are hidden
    expect(find.text(l10n.p_journey_table_kilometre_label), findsOneWidget);
    expect(find.text('+'), findsNothing);
    expect(find.text('-'), findsNothing);

    // click on km header
    await tapElement(tester, find.text(l10n.p_journey_table_kilometre_label));

    // check km is hidden, up and down gradients are shown
    expect(find.text(l10n.p_journey_table_kilometre_label), findsNothing);
    expect(find.text('+'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);

    // click on gradient down header
    await tapElement(tester, find.text('-'));

    // check km is shown, up and down gradients are hidden
    expect(find.text(l10n.p_journey_table_kilometre_label), findsOneWidget);
    expect(find.text('+'), findsNothing);
    expect(find.text('-'), findsNothing);

    // click on km header
    await tapElement(tester, find.text(l10n.p_journey_table_kilometre_label));

    // check revert back to km after delay
    await waitUntilExists(tester, find.text(l10n.p_journey_table_kilometre_label));

    await disconnect(tester);
  });

  testWidgets('settings_whenStationSignalHidden_thenHidesCorrectSignals|wfJtznpIEKWtPVmb9Rw0|tests:811', (
    tester,
  ) async {
    await IntegrationTestApp.start(tester);
    await loadJourney(tester, trainNumber: 'T9999M');

    await stopAutomaticAdvancement(tester);

    final scrollableFinder = find.byType(AnimatedList);
    expect(scrollableFinder, findsOneWidget);

    // Check entry and exit signals are shown
    await tester.dragUntilVisible(find.text(l10n.c_main_signal_function_entry), scrollableFinder, const Offset(0, 50));
    expect(find.text(l10n.c_main_signal_function_entry), findsAny);
    await tester.dragUntilVisible(find.text(l10n.c_main_signal_function_exit), scrollableFinder, const Offset(0, 50));
    expect(find.text(l10n.c_main_signal_function_exit), findsAny);

    // Navigate to settings page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

    // disable decisive gradient setting
    await tapElement(tester, find.text(l10n.p_settings_page_signal_station_setting));

    // Navigate back to fahrordnung page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_journey_title));

    // Check entry and exit signals no longer shown
    expect(find.text(l10n.c_main_signal_function_entry), findsNothing);
    expect(find.text(l10n.c_main_signal_function_exit), findsNothing);

    await disconnect(tester);
  });

  testWidgets('settings_whenStationSignalHidden_thenChevronPositionsCorrectly|3XKYDX4SwTJLxyNqgMoi|tests:811', (
    tester,
  ) async {
    await IntegrationTestApp.start(tester);

    // Navigate to settings page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

    // disable decisive gradient setting
    await tapElement(tester, find.text(l10n.p_settings_page_signal_station_setting));

    // Navigate back to fahrordnung page
    await openDrawer(tester);
    await tapElement(tester, find.text(l10n.w_navigation_drawer_journey_title));

    await loadJourney(tester, trainNumber: 'T9999');

    // Check entry and exit signals no longer shown
    expect(find.text(l10n.c_main_signal_function_entry), findsNothing);
    expect(find.text(l10n.c_main_signal_function_exit), findsNothing);

    // Check chevron is positioning correctly
    await waitUntilExists(tester, findChevronPositionAtRowWithText('0.5'));
    await waitUntilExists(tester, findChevronPositionAtRowWithText('1.2'));
    await waitUntilExists(tester, findChevronPositionAtRowWithText('2.4'));

    await disconnect(tester);
  });

  testWidgets(
    'settings_whenFontSizeBigSelected_thenShowsBigTextsAndAdvancesAutomatically|5cu7K02L0ObH99ufWNOW|tests:593',
    (tester) async {
      await IntegrationTestApp.start(tester);

      // Navigate to settings page
      await openDrawer(tester);
      await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

      final segmentedButtonFinder = find.byKey(SettingsPage.fontSizeSegmentedButtonKey);
      await tester.ensureVisible(segmentedButtonFinder);
      expect(tester.widget<SBBSegmentedButton<FontSize>>(segmentedButtonFinder).selected, FontSize.normal);

      // select big font size
      await tapElement(tester, find.byKey(SettingsPage.fontSizeSegmentKey(.big)));
      expect(tester.widget<SBBSegmentedButton<FontSize>>(segmentedButtonFinder).selected, FontSize.big);

      // Navigate back to fahrordnung page
      await openDrawer(tester);
      await tapElement(tester, find.text(l10n.w_navigation_drawer_journey_title));

      await loadJourney(tester, trainNumber: 'T9');

      // table header uses next bigger text size (small 14 -> medium 16)
      expect(_fontSizeOf(tester, find.text(l10n.p_journey_table_kilometre_label)), SBBTextStyles.mediumFontSize);

      // chevron positions correctly with unchanged row heights
      expect(findChevronPositionAtRowWithText('Bern'), findsAny);
      for (final location in ['B2', 'B3', 'Burgdorf']) {
        await waitUntilExists(tester, findChevronPositionAtRowWithText(location));
      }

      await disconnect(tester);
    },
  );

  testWidgets('settings_whenFontSizeNotChanged_thenShowsNormalTexts|JwBv8cFSerpjUrjYd5D4|tests:593', (tester) async {
    await IntegrationTestApp.start(tester);
    await loadJourney(tester, trainNumber: 'T9');

    expect(_fontSizeOf(tester, find.text(l10n.p_journey_table_kilometre_label)), SBBTextStyles.smallFontSize);

    await disconnect(tester);
  });

  group('T45 nsp signals', () {
    testWidgets(
      'settings_whenStationSignalsToggled_thenHidesButKeepsEtcsStopSigns|VxFGyvH5oEItemAd3evQ|tests:1628,1484',
      (tester) async {
        await IntegrationTestApp.start(tester);
        await loadJourney(tester, trainNumber: 'T45');
        await stopAutomaticAdvancement(tester);

        final scrollableFinder = find.byType(AnimatedList);
        expect(scrollableFinder, findsOneWidget);

        // Station signals (entry/intermediate/track end) and ETCS stop signs are visible.
        await tester.dragUntilVisible(find.text('E1'), scrollableFinder, const Offset(0, -50));
        await tester.dragUntilVisible(find.text('AB1'), scrollableFinder, const Offset(0, -50));
        await tester.dragUntilVisible(find.text('ESS1'), scrollableFinder, const Offset(0, -50));
        await tester.dragUntilVisible(find.text('ESS2'), scrollableFinder, const Offset(0, -50));
        await tester.dragUntilVisible(find.text('ESS3'), scrollableFinder, const Offset(0, -50));
        await tester.dragUntilVisible(find.text('ESS3'), scrollableFinder, const Offset(0, -50));
        await tester.dragUntilVisible(find.text('TE1'), scrollableFinder, const Offset(0, -50));

        await _toggleSignalSwitch(tester, SettingsPage.stationSignalSwitchKey);

        // Station signals are gone, ETCS stop signs remain.
        expect(find.text('E1'), findsNothing);
        expect(find.text('AB1'), findsNothing);
        expect(find.text('AB2'), findsNothing);
        expect(find.text('TE1'), findsNothing);
        expect(find.text('ESS1'), findsAny);
        expect(find.text('ESS2'), findsAny);
        expect(find.text('ESS3'), findsAny);

        await disconnect(tester);
      },
    );

    testWidgets(
      'settings_whenEtcsConventionalToggled_thenHidesOnlyConventionalStopSign|D70x81OKbP7Mf1fPtJeJ|tests:1628,1484',
      (tester) async {
        await IntegrationTestApp.start(tester);
        await loadJourney(tester, trainNumber: 'T45');
        await stopAutomaticAdvancement(tester);

        final scrollableFinder = find.byType(AnimatedList);
        expect(scrollableFinder, findsOneWidget);

        // All three ETCS stop signs are visible by default.
        await tester.dragUntilVisible(find.text('ESS1'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS1'), findsAny);
        await tester.dragUntilVisible(find.text('ESS2'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS2'), findsAny);
        await tester.dragUntilVisible(find.text('ESS3'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS3'), findsAny);

        await _toggleSignalSwitch(tester, SettingsPage.ectsConventionalSpeedSignalSwitchKey);

        // ESS1 lives inside the conventional speed segment (1500m-2500m) → hidden.
        expect(find.text('ESS1'), findsNothing);
        await tester.dragUntilVisible(find.text('ESS2'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS2'), findsAny);
        await tester.dragUntilVisible(find.text('ESS3'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS3'), findsAny);

        // Station signals are unaffected.
        await tester.dragUntilVisible(find.text('E1'), scrollableFinder, const Offset(0, 50));
        expect(find.text('E1'), findsAny);

        await disconnect(tester);
      },
    );

    testWidgets(
      'settings_whenEtcsExtendedToggled_thenHidesOnlyExtendedStopSigns|WyFGcqFBAgRTeltqj00Q|tests:1628,1484',
      (tester) async {
        await IntegrationTestApp.start(tester);
        await loadJourney(tester, trainNumber: 'T45');
        await stopAutomaticAdvancement(tester);

        final scrollableFinder = find.byType(AnimatedList);
        expect(scrollableFinder, findsOneWidget);

        // All three ETCS stop signs are visible by default.
        await tester.dragUntilVisible(find.text('ESS1'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS1'), findsAny);
        await tester.dragUntilVisible(find.text('ESS2'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS2'), findsAny);
        await tester.dragUntilVisible(find.text('ESS3'), scrollableFinder, const Offset(0, -50));
        expect(find.text('ESS3'), findsAny);

        await _toggleSignalSwitch(tester, SettingsPage.ectsExtendedSpeedSignalSwitchKey);

        // ESS2 (extSpeedReversingImpossible 2500-3000m) and ESS3 (extSpeedReversingPossible 3000-3499m) are hidden.
        expect(find.text('ESS2'), findsNothing);
        expect(find.text('ESS3'), findsNothing);

        // ESS1 (conventional) remains.
        expect(find.text('ESS1'), findsAny);

        // Station signals stay untouched.
        expect(find.text('E1'), findsAny);
        expect(find.text('AB2'), findsAny);

        await disconnect(tester);
      },
    );

    testWidgets('settings_whenBothEtcsToggledOff_thenHidesAllEtcsStopSigns|X7guyj0RrgJ3kyCghZap|tests:1628,1484', (
      tester,
    ) async {
      await IntegrationTestApp.start(tester);
      await loadJourney(tester, trainNumber: 'T45');
      await stopAutomaticAdvancement(tester);

      final scrollableFinder = find.byType(AnimatedList);
      expect(scrollableFinder, findsOneWidget);

      await _toggleSignalSwitch(tester, SettingsPage.ectsConventionalSpeedSignalSwitchKey);
      await _toggleSignalSwitch(tester, SettingsPage.ectsExtendedSpeedSignalSwitchKey);

      // All ETCS stop signs are hidden.
      expect(find.text('ESS1'), findsNothing);
      expect(find.text('ESS2'), findsNothing);
      expect(find.text('ESS3'), findsNothing);

      // Station signals remain visible.
      expect(find.text('E1'), findsAny);
      expect(find.text('AB1'), findsAny);

      await disconnect(tester);
    });
  });
}

/// Opens settings, toggles the switch identified by [switchKey] and returns to the journey screen.
Future<void> _toggleSignalSwitch(WidgetTester tester, Key switchKey) async {
  await openDrawer(tester);
  await tapElement(tester, find.text(l10n.w_navigation_drawer_settings_title));

  final switchFinder = find.byKey(switchKey);
  expect(switchFinder, findsOneWidget);
  await tester.ensureVisible(switchFinder);
  await tapElement(tester, switchFinder);

  await openDrawer(tester);
  await tapElement(tester, find.text(l10n.w_navigation_drawer_journey_title));
}

double? _fontSizeOf(WidgetTester tester, Finder textFinder) {
  final richText = tester.widget<RichText>(find.descendant(of: textFinder.first, matching: find.byType(RichText)));
  return richText.text.style?.fontSize;
}

Future<void> _confirmSelection(WidgetTester tester) async {
  await tapElement(tester, find.byKey(SelectCompanyModal.confirmButtonKey));
}
