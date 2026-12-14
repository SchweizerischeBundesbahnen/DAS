import 'dart:async';

import 'package:app/pages/journey/view_model/journey_settings_view_model.dart';
import 'package:app/pages/journey/view_model/journey_view_model.dart';
import 'package:app/pages/journey/view_model/model/journey_settings.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:core_data/component.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

import '../../../test_util.dart';
import 'journey_settings_view_model_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<JourneyViewModel>(),
  MockSpec<RuFeatureProvider>(),
])
void main() {
  late JourneySettingsViewModel testee;
  late MockJourneyViewModel mockJourneyViewModel;
  late MockRuFeatureProvider mockRuFeatureProvider;
  late BehaviorSubject<Journey?> rxMockJourney;
  late StreamSubscription<JourneySettings> modelSubscription;
  late List<dynamic> emitRegister;
  bool onBrakeSeriesUpdatedCalled = false;

  setUp(() {
    onBrakeSeriesUpdatedCalled = false;
    mockJourneyViewModel = MockJourneyViewModel();
    mockRuFeatureProvider = MockRuFeatureProvider();
    rxMockJourney = BehaviorSubject<Journey?>.seeded(null);
    when(mockJourneyViewModel.journey).thenAnswer((_) => rxMockJourney.stream);

    testee = JourneySettingsViewModel(
      featureProvider: mockRuFeatureProvider,
      journeyViewModel: mockJourneyViewModel,
    );
    emitRegister = <dynamic>[];
    modelSubscription = testee.model.listen(emitRegister.add);
    processStreams();

    emitRegister.clear();
  });

  tearDown(() {
    modelSubscription.cancel();
    emitRegister.clear();
    testee.dispose();
    rxMockJourney.close();
  });

  test('constructor_whenCalled_buildsSubscription', () => expect(rxMockJourney.hasListener, isTrue));

  test('updateBrakeSeries_whenCalled_emitsCorrectBrakeSeries', () {
    // GIVEN
    final aBrakeSeries = BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 100);
    // WHEN
    testee.updateBrakeSeries(aBrakeSeries);
    processStreams();
    // THEN
    expect(testee.modelValue, equals(JourneySettings(selectedBrakeSeries: aBrakeSeries)));
    expect(emitRegister, hasLength(1));
  });

  test('updateExpandedGroups_whenCalled_emitsCorrectExpandedGroups', () {
    // GIVEN
    final aExpandedGroups = const [1, 2];

    // WHEN
    testee.updateExpandedGroups(aExpandedGroups);
    processStreams();

    // THEN
    expect(testee.modelValue, equals(JourneySettings(expandedGroups: aExpandedGroups)));
    expect(emitRegister, hasLength(1));
    expect(onBrakeSeriesUpdatedCalled, isFalse);
  });

  test('dispose_whenCalled_cancelsSubscription', () {
    // WHEN
    testee.dispose();
    processStreams();

    // THEN
    expect(rxMockJourney.hasListener, isFalse);
  });

  test('onJourneyChanged_whenTrainSeriesNAndRuFeatureEnabled_thenInitialBrakeSeriesSet', () async {
    // GIVEN
    when(mockRuFeatureProvider.isRuFeatureEnabled(.trainSeriesNAvailable)).thenAnswer((_) async => true);
    final brakeSeries = BrakeSeries(trainSeries: TrainSeries.N, brakedWeightPercentage: 100);
    final journey = Journey(
      metadata: Metadata(
        trainIdentification: TrainIdentification(companyCode: '1', trainNumber: '1', date: DateTime(2026)),
        brakeSeries: brakeSeries,
      ),
      data: const [],
    );

    // WHEN
    rxMockJourney.add(journey);
    await processStreams();

    // THEN
    expect(testee.modelValue.initialBrakeSeries, equals(brakeSeries));
  });

  test('onJourneyChanged_whenTrainSeriesNAndRuFeatureDisabled_thenInitialBrakeSeriesNull', () async {
    // GIVEN
    when(mockRuFeatureProvider.isRuFeatureEnabled(.trainSeriesNAvailable)).thenAnswer((_) async => false);
    final brakeSeries = BrakeSeries(trainSeries: TrainSeries.N, brakedWeightPercentage: 100);
    final journey = Journey(
      metadata: Metadata(
        trainIdentification: TrainIdentification(companyCode: '1', trainNumber: '1', date: DateTime(2026)),
        brakeSeries: brakeSeries,
      ),
      data: const [],
    );

    // WHEN
    rxMockJourney.add(journey);
    await processStreams();

    // THEN
    expect(testee.modelValue.initialBrakeSeries, isNull);
  });

  test('onJourneyChanged_whenTrainSeriesNotN_thenInitialBrakeSeriesSetWithoutCheckingRuFeature', () async {
    // GIVEN
    final brakeSeries = BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 100);
    final journey = Journey(
      metadata: Metadata(
        trainIdentification: TrainIdentification(companyCode: '1', trainNumber: '1', date: DateTime(2026)),
        brakeSeries: brakeSeries,
      ),
      data: const [],
    );

    // WHEN
    rxMockJourney.add(journey);
    await processStreams();

    // THEN
    expect(testee.modelValue.initialBrakeSeries, equals(brakeSeries));
    verifyNever(mockRuFeatureProvider.isRuFeatureEnabled(any));
  });

  test('availableBrakeSeries_whenMetadataNull_thenReturnsEmptySet', () async {
    // WHEN
    final result = await testee.availableBrakeSeries(null);

    // THEN
    expect(result, isEmpty);
    verifyNever(mockRuFeatureProvider.isRuFeatureEnabled(any));
  });

  test('availableBrakeSeries_whenRuFeatureEnabled_thenReturnsAllBrakeSeries', () async {
    // GIVEN
    when(mockRuFeatureProvider.isRuFeatureEnabled(.trainSeriesNAvailable)).thenAnswer((_) async => true);
    final brakeSeriesN = BrakeSeries(trainSeries: TrainSeries.N, brakedWeightPercentage: 100);
    final brakeSeriesR = BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 150);
    final brakeSeriesA = BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 100);
    final metadata = Metadata(
      trainIdentification: TrainIdentification(companyCode: '1', trainNumber: '1', date: DateTime(2026)),
      availableBrakeSeries: {brakeSeriesN, brakeSeriesR, brakeSeriesA},
    );

    // WHEN
    final result = await testee.availableBrakeSeries(metadata);

    // THEN
    expect(result, equals({brakeSeriesN, brakeSeriesR, brakeSeriesA}));
  });

  test('availableBrakeSeries_whenRuFeatureDisabled_thenFiltersOutSeriesN', () async {
    // GIVEN
    when(mockRuFeatureProvider.isRuFeatureEnabled(.trainSeriesNAvailable)).thenAnswer((_) async => false);
    final brakeSeriesN = BrakeSeries(trainSeries: TrainSeries.N, brakedWeightPercentage: 100);
    final brakeSeriesR = BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 150);
    final brakeSeriesA = BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 100);
    final metadata = Metadata(
      trainIdentification: TrainIdentification(companyCode: '1', trainNumber: '1', date: DateTime(2026)),
      availableBrakeSeries: {brakeSeriesN, brakeSeriesR, brakeSeriesA},
    );

    // WHEN
    final result = await testee.availableBrakeSeries(metadata);

    // THEN
    expect(result, equals({brakeSeriesR, brakeSeriesA}));
  });
}
