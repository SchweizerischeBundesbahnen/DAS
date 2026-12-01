import 'package:app/di/di.dart';
import 'package:app/pages/journey/journey_screen/widgets/journey_table.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

import '../app_test.dart';
import '../integration/integration_test_app.dart';
import '../mocks/mock_ru_feature_provider.dart';
import '../util/test_utils.dart';

void main() {
  testWidgets('brakeSeries_whenDefaultMissing_thenShowsQuestionMarks|e3YDk2VuPDFkNZxENqh1|tests:89', (tester) async {
    await IntegrationTestApp.start(tester);
    await loadJourney(tester, trainNumber: 'T6');

    final brakeSeriesHeaderCell = find.byKey(JourneyTable.brakeSeriesHeaderKey);
    expect(brakeSeriesHeaderCell, findsOneWidget);
    expect(find.descendant(of: brakeSeriesHeaderCell, matching: find.text('??')), findsOneWidget);

    await disconnect(tester);
  });

  testWidgets('brakeSeries_whenDefaultFromTrainCharacteristics_thenShowsR115|8coWWI2zvgkHncg31Pgp|tests:89', (
    tester,
  ) async {
    await IntegrationTestApp.start(tester);
    await loadJourney(tester, trainNumber: 'T5');

    final brakeSeriesHeaderCell = find.byKey(JourneyTable.brakeSeriesHeaderKey);
    expect(brakeSeriesHeaderCell, findsOneWidget);
    expect(find.descendant(of: brakeSeriesHeaderCell, matching: find.text('R115')), findsOneWidget);

    await disconnect(tester);
  });

  testWidgets('brakeSeries_whenOpened_thenShowsAllOptions|8iPNeVrZhcbzOth6Ao2K|tests:89', (tester) async {
    await IntegrationTestApp.start(tester);
    await loadJourney(tester, trainNumber: 'T5');

    // Open brake series bottom sheet
    await tapElement(tester, find.byKey(JourneyTable.brakeSeriesHeaderKey));

    final expectedCategories = {'R', 'A', 'D'};

    for (final entry in expectedCategories) {
      expect(find.text(entry), findsOneWidget);
    }

    final expectedOptions = {
      'R105',
      'R115',
      'R125',
      'R135',
      'R150',
      'A50',
      'A60',
      'A65',
      'A70',
      'A75',
      'A80',
      'A85',
      'A95',
      'A105',
      'A115',
      'D30',
    };

    for (final entry in expectedOptions) {
      expect(find.text(entry), findsAtLeast(1));
    }

    await disconnect(tester);
  });

  testWidgets('brakeSeries_whenNoBrakeSeriesDefined_thenShowsMessage|nzj1s9oCEioBI3FtabVR|tests:89', (tester) async {
    await IntegrationTestApp.start(tester);
    await loadJourney(tester, trainNumber: 'T4');

    // Open brake series bottom sheet
    await tapElement(tester, find.byKey(JourneyTable.brakeSeriesHeaderKey));

    expect(find.text(l10n.p_journey_brake_series_empty), findsOneWidget);

    await disconnect(tester);
  });

  testWidgets(
    'brakeSeries_whenTrainSeriesNAndRuFeatureSet_thenHasCorrectAvailabilityAndInitialValue|NTjbyXOugWrYC84Ro3ei|tests:2908',
    (
      tester,
    ) async {
      await IntegrationTestApp.start(tester);
      final featureProvider = DI.get<RuFeatureProvider>() as MockRuFeatureProvider;
      featureProvider.enableFeature(.trainSeriesNAvailable);

      await loadJourney(tester, trainNumber: 'T59');

      // Initial value is set to N100 from train characteristics
      final brakeSeriesHeaderCell = find.byKey(JourneyTable.brakeSeriesHeaderKey);
      expect(brakeSeriesHeaderCell, findsOneWidget);
      expect(find.descendant(of: brakeSeriesHeaderCell, matching: find.text('N100')), findsOneWidget);

      // Open brake series bottom sheet
      await tapElement(tester, find.byKey(JourneyTable.brakeSeriesHeaderKey));

      // N series is displayed
      expect(find.text('N'), findsOneWidget);
      expect(find.text('N100'), findsAtLeast(1));
      expect(find.text('N150'), findsAtLeast(1));

      // Close bottom sheet
      final closeButton = find.descendant(
        of: find.byType(SBBBottomSheet),
        matching: find.byType(SBBTertiaryButtonSmall),
      );
      await tapElement(tester, closeButton);

      // Close journey
      await stopAutomaticAdvancement(tester);
      await closeJourney(tester);

      // Disable feature
      featureProvider.disableFeature(.trainSeriesNAvailable);

      // Reopen journey
      await loadJourney(tester, trainNumber: 'T59');

      // Initial value is not set
      final brakeSeriesHeaderCellAfter = find.byKey(JourneyTable.brakeSeriesHeaderKey);
      expect(brakeSeriesHeaderCellAfter, findsOneWidget);
      expect(find.descendant(of: brakeSeriesHeaderCellAfter, matching: find.text('??')), findsOneWidget);

      // Open brake series bottom sheet
      await tapElement(tester, find.byKey(JourneyTable.brakeSeriesHeaderKey));

      // N series is not available
      expect(find.text('N'), findsNothing);
      expect(find.text('N100'), findsNothing);
      expect(find.text('N150'), findsNothing);

      // Close bottom sheet
      final closeButtonAfter = find.descendant(
        of: find.byType(SBBBottomSheet),
        matching: find.byType(SBBTertiaryButtonSmall),
      );
      await tapElement(tester, closeButtonAfter);

      await disconnect(tester);
    },
  );
}
