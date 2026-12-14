import 'package:app/di/di.dart';
import 'package:app/pages/journey/journey_page.dart';
import 'package:app/pages/journey/journey_screen/header/widgets/journey_identifier.dart';
import 'package:app/pages/journey/journey_screen/header/widgets/journey_search_overlay.dart';
import 'package:app/pages/journey/selection/journey_selection_page.dart';
import 'package:app/pages/journey/selection/location_permission_dialog.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:app/util/app_lifecycle_view_model.dart';
import 'package:app/widgets/company_selection/widgets/select_company_input.dart';
import 'package:app/widgets/company_selection/widgets/select_company_modal.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:settings/component.dart';

import '../app_test.dart';
import '../integration/integration_test_app.dart';
import '../mocks/mock_geolocator_platform.dart';
import '../mocks/mock_ru_feature_provider.dart';
import '../mocks/mock_settings_repository.dart';
import '../util/test_utils.dart';

void main() {
  group('location permission tests', () {
    testWidgets(
      'locationPermission_whenDeniedAndDialogDismissed_thenClosesJourney|8CvKB6CezAjjCNC0ordJ|tests:3058',
      (tester) async {
        await IntegrationTestApp.start(tester);

        final ruFeatureProvider = DI.get<RuFeatureProvider>() as MockRuFeatureProvider;
        ruFeatureProvider.enableFeature(RuFeatureKeys.warnapp);

        final mockGeolocator = DI.get<GeolocatorPlatform>() as MockGeolocatorPlatform;
        mockGeolocator.permissionStatus = .denied;
        mockGeolocator.requestPermissionResult = .denied;

        await loadJourney(tester, trainNumber: 'T9999M', company: companySBBCH);

        // Dialog should be shown
        await waitUntilExists(tester, find.byType(LocationPermissionDialog));
        expect(find.byType(LocationPermissionDialog), findsOneWidget);

        // Dismiss dialog
        await tapElement(tester, find.byKey(LocationPermissionDialog.cancelButtonKey));

        // Journey should end and navigate back to selection page
        await waitUntilExists(tester, find.byType(JourneySelectionPage));
        expect(find.byType(LocationPermissionDialog), findsNothing);
        expect(find.byType(JourneyPage), findsNothing);
      },
    );

    testWidgets(
      'locationPermission_whenGrantedDuringDialogOnResume_thenKeepsJourneyOpen|dZZT9bzmjOlO9DQU5u3I|tests:3058',
      (tester) async {
        await IntegrationTestApp.start(tester);

        final ruFeatureProvider = DI.get<RuFeatureProvider>() as MockRuFeatureProvider;
        ruFeatureProvider.enableFeature(RuFeatureKeys.warnapp);

        final mockGeolocator = DI.get<GeolocatorPlatform>() as MockGeolocatorPlatform;
        mockGeolocator.permissionStatus = .denied;
        mockGeolocator.requestPermissionResult = .denied;

        await loadJourney(tester, trainNumber: 'T9999M', company: companySBBCH);

        // Dialog should be shown
        await waitUntilExists(tester, find.byType(LocationPermissionDialog));
        expect(find.byType(LocationPermissionDialog), findsOneWidget);

        // Permission is now granted in settings
        mockGeolocator.permissionStatus = .whileInUse;

        // Trigger app resume via AppLifecycleViewModel
        final appLifecycleViewModel = DI.get<AppLifecycleViewModel>();
        appLifecycleViewModel.updateState(AppLifecycleState.paused);
        appLifecycleViewModel.updateState(AppLifecycleState.resumed);
        await tester.pumpAndSettle();

        // Dialog should be dismissed and journey should remain open
        expect(find.byType(LocationPermissionDialog), findsNothing);
        expect(find.byType(JourneyPage), findsOneWidget);

        await disconnect(tester);
      },
    );

    testWidgets(
      'locationPermission_whenWarnappDisabledThenEnabledOnTrainSwitch_thenShowsDialog|cRsF1kpFro7dZE9t7Rjs|tests:3058',
      (tester) async {
        await IntegrationTestApp.start(tester);

        final ruFeatureProvider = DI.get<RuFeatureProvider>() as MockRuFeatureProvider;
        ruFeatureProvider.disableFeature(RuFeatureKeys.warnapp);

        final mockGeolocator = DI.get<GeolocatorPlatform>() as MockGeolocatorPlatform;
        mockGeolocator.permissionStatus = .denied;
        mockGeolocator.requestPermissionResult = .denied;

        // Open T9999M with SBBP
        await loadJourney(tester, trainNumber: 'T9999M', company: companySBBP);

        // Journey is displayed, no dialog shown
        expect(find.byType(JourneyPage), findsOneWidget);
        expect(find.byType(LocationPermissionDialog), findsNothing);

        // Enable warnapp
        ruFeatureProvider.enableFeature(RuFeatureKeys.warnapp);

        // Click on train number to open JourneySearchOverlay
        final journeyIdentifier = find.descendant(
          of: find.byType(JourneySearchOverlay),
          matching: find.byKey(JourneyIdentifier.journeyIdentifierKey),
        );
        await tapElement(tester, journeyIdentifier, warnIfMissed: false);
        await Future.delayed(const Duration(milliseconds: 250));

        // Enter train number T9999M
        final trainNumberText = findTextInputByPlaceholder(l10n.p_train_selection_trainnumber_description);
        expect(trainNumberText, findsOneWidget);
        await enterText(tester, trainNumberText, 'T9999M');

        // Select company SBBCH
        final companyInput = find.descendant(
          of: find.byType(JourneySearchOverlay),
          matching: find.byType(SelectCompanyInput),
        );
        await tapElement(tester, companyInput, warnIfMissed: false);

        final filterField = find.byKey(SelectCompanyModal.filterFieldKey);
        expect(filterField, findsOneWidget);
        await enterText(tester, filterField, companySBBCH.shortName);
        await tapElement(
          tester,
          find.byWidgetPredicate((widget) => widget is SBBRadioListItem && widget.value == companySBBCH.code),
        );

        // Load journey
        final primaryButton = find.descendant(
          of: find.byType(JourneySearchOverlay),
          matching: find.byWidgetPredicate((widget) => widget is SBBPrimaryButton).first,
        );
        await tapElement(tester, primaryButton);
        await confirmCloseJourneyDialogIfShown(tester);

        // Dialog should be displayed
        await waitUntilExists(tester, find.byType(LocationPermissionDialog));
        expect(find.byType(LocationPermissionDialog), findsOneWidget);

        await disconnect(tester);
      },
    );

    testWidgets(
      'locationPermission_whenSettingsButtonPressed_thenCallsOpenAppSettings|ovjgLv77hJRIebZli1XW|tests:3058',
      (tester) async {
        await IntegrationTestApp.start(tester);

        final ruFeatureProvider = DI.get<RuFeatureProvider>() as MockRuFeatureProvider;
        ruFeatureProvider.enableFeature(RuFeatureKeys.warnapp);

        final mockGeolocator = DI.get<GeolocatorPlatform>() as MockGeolocatorPlatform;
        mockGeolocator.permissionStatus = .denied;
        mockGeolocator.requestPermissionResult = .denied;
        mockGeolocator.appSettingsOpened = false;

        await loadJourney(tester, trainNumber: 'T9999M', company: companySBBCH);

        // Dialog should be shown
        await waitUntilExists(tester, find.byType(LocationPermissionDialog));
        expect(find.byType(LocationPermissionDialog), findsOneWidget);

        // Click settings button
        await tapElement(tester, find.byKey(LocationPermissionDialog.settingsButtonKey));

        // Verify openAppSettings was called on GeolocatorPlatform mock
        expect(mockGeolocator.appSettingsOpened, isTrue);

        // Clean up
        await tapElement(tester, find.byKey(LocationPermissionDialog.cancelButtonKey));
        await waitUntilExists(tester, find.byType(JourneySelectionPage));
      },
    );
  });
}
