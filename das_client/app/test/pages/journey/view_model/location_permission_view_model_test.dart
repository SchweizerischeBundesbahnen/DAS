import 'dart:async';

import 'package:app/pages/journey/view_model/journey_view_model.dart';
import 'package:app/pages/journey/view_model/location_permission_view_model.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:app/util/app_lifecycle_view_model.dart';
import 'package:core_data/component.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:rxdart/rxdart.dart';
import 'package:settings/component.dart';
import 'package:sfera/component.dart';

import '../../../test_util.dart';
import 'location_permission_view_model_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<JourneyViewModel>(),
  MockSpec<RuFeatureProvider>(),
  MockSpec<GeolocatorPlatform>(),
  MockSpec<AppLifecycleViewModel>(),
])
void main() {
  late LocationPermissionViewModel testee;
  late MockJourneyViewModel mockJourneyViewModel;
  late MockRuFeatureProvider mockRuFeatureProvider;
  late MockGeolocatorPlatform mockGeolocatorPlatform;
  late MockAppLifecycleViewModel mockAppLifecycleViewModel;
  late BehaviorSubject<Journey?> rxMockJourney;
  late PublishSubject<void> rxOnResumed;
  late StreamSubscription<bool> modelSubscription;
  late List<bool> emitRegister;

  Journey createMockJourney({required String trainNumber}) {
    return Journey(
      metadata: Metadata(
        trainIdentification: TrainIdentification(
          companyCode: '11',
          trainNumber: trainNumber,
          date: DateTime(2026, 12, 3),
        ),
      ),
      data: const [],
    );
  }

  setUp(() {
    mockJourneyViewModel = MockJourneyViewModel();
    mockRuFeatureProvider = MockRuFeatureProvider();
    mockGeolocatorPlatform = MockGeolocatorPlatform();
    mockAppLifecycleViewModel = MockAppLifecycleViewModel();
    rxMockJourney = BehaviorSubject<Journey?>.seeded(null);
    rxOnResumed = PublishSubject<void>();
    GetIt.I.registerSingleton<GeolocatorPlatform>(mockGeolocatorPlatform);
    when(mockJourneyViewModel.journey).thenAnswer((_) => rxMockJourney.stream);
    when(mockAppLifecycleViewModel.onResumed).thenAnswer((_) => rxOnResumed.stream);

    testee = LocationPermissionViewModel(
      ruFeatureProvider: mockRuFeatureProvider,
      appLifecycleViewModel: mockAppLifecycleViewModel,
      journeyViewModel: mockJourneyViewModel,
      geolocatorPlatform: mockGeolocatorPlatform,
    );
    emitRegister = <bool>[];
    modelSubscription = testee.permissionDenied.listen(emitRegister.add);
    processStreams();
  });

  tearDown(() {
    modelSubscription.cancel();
    emitRegister.clear();
    testee.dispose();
    rxMockJourney.close();
    rxOnResumed.close();
    GetIt.I.reset();
  });

  test('constructor_whenCalled_subscribesToJourneyStream', () {
    expect(rxMockJourney.hasListener, isTrue);
  });

  test('onJourneyChanged_whenJourneyIsNull_thenDoesNotCheckFeatureOrPermission', () async {
    rxMockJourney.add(null);
    await pumpEventQueue();

    verifyNever(mockRuFeatureProvider.isRuFeatureEnabled(any));
    verifyNever(mockGeolocatorPlatform.checkPermission());
    expect(testee.isPermissionDenied, isFalse);
  });

  test('onJourneyChanged_whenWarnappDisabled_thenDoesNotCheckPermissionAndEmitsFalse', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => false);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();

    verify(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).called(1);
    verifyNever(mockGeolocatorPlatform.checkPermission());
    verifyNever(mockGeolocatorPlatform.requestPermission());
    expect(testee.isPermissionDenied, isFalse);
  });

  test('onJourneyChanged_whenWarnappEnabledAndPermissionAlreadyWhileInUse_thenEmitsFalse', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.whileInUse);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();

    verify(mockGeolocatorPlatform.checkPermission()).called(1);
    verifyNever(mockGeolocatorPlatform.requestPermission());
    expect(testee.isPermissionDenied, isFalse);
  });

  test('onJourneyChanged_whenWarnappEnabledAndPermissionAlreadyAlways_thenEmitsFalse', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.always);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();

    verify(mockGeolocatorPlatform.checkPermission()).called(1);
    verifyNever(mockGeolocatorPlatform.requestPermission());
    expect(testee.isPermissionDenied, isFalse);
  });

  test('onJourneyChanged_whenPermissionDeniedInitiallyAndGrantedOnRequest_thenEmitsFalse', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.denied);
    when(mockGeolocatorPlatform.requestPermission()).thenAnswer((_) async => LocationPermission.whileInUse);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();

    verify(mockGeolocatorPlatform.checkPermission()).called(1);
    verify(mockGeolocatorPlatform.requestPermission()).called(1);
    expect(testee.isPermissionDenied, isFalse);
  });

  test('onJourneyChanged_whenPermissionDeniedInitiallyAndDeniedOnRequest_thenEmitsTrue', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.denied);
    when(mockGeolocatorPlatform.requestPermission()).thenAnswer((_) async => LocationPermission.denied);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();

    verify(mockGeolocatorPlatform.checkPermission()).called(1);
    verify(mockGeolocatorPlatform.requestPermission()).called(1);
    expect(testee.isPermissionDenied, isTrue);
  });

  test('onJourneyChanged_whenPermissionDeniedForever_thenRequestsPermissionAndEmitsTrue', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.deniedForever);
    when(mockGeolocatorPlatform.requestPermission()).thenAnswer((_) async => LocationPermission.deniedForever);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();

    verify(mockGeolocatorPlatform.checkPermission()).called(1);
    verify(mockGeolocatorPlatform.requestPermission()).called(1);
    expect(testee.isPermissionDenied, isTrue);
  });

  test('resetPermissionDenied_whenCalled_resetsStateToFalse', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.denied);
    when(mockGeolocatorPlatform.requestPermission()).thenAnswer((_) async => LocationPermission.denied);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();
    expect(testee.isPermissionDenied, isTrue);

    testee.resetPermissionDenied();
    await pumpEventQueue();
    expect(testee.isPermissionDenied, isFalse);
  });

  test('onJourneyChanged_whenJourneyChangesToAnotherTrain_thenRunsCheckAgain', () async {
    when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.whileInUse);

    rxMockJourney.add(createMockJourney(trainNumber: '1234'));
    await pumpEventQueue();
    expect(testee.isPermissionDenied, isFalse);

    // Second train arrives, permission now denied
    when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.denied);
    when(mockGeolocatorPlatform.requestPermission()).thenAnswer((_) async => LocationPermission.denied);

    rxMockJourney.add(createMockJourney(trainNumber: '5678'));
    await pumpEventQueue();

    expect(testee.isPermissionDenied, isTrue);
  });

  group('onResumed', () {
    test('onResumed_whenNoJourneyActive_thenDoesNotCheckPermission', () async {
      rxOnResumed.add(null);
      await pumpEventQueue();

      verifyNever(mockRuFeatureProvider.isRuFeatureEnabled(any));
      verifyNever(mockGeolocatorPlatform.checkPermission());
      expect(testee.isPermissionDenied, isFalse);
    });

    test('onResumed_whenJourneyActiveAndWarnappDisabled_thenDoesNotCheckPermissionAndEmitsFalse', () async {
      when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => false);

      rxMockJourney.add(createMockJourney(trainNumber: '1234'));
      await pumpEventQueue();
      clearInteractions(mockRuFeatureProvider);
      clearInteractions(mockGeolocatorPlatform);

      rxOnResumed.add(null);
      await pumpEventQueue();

      verify(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).called(1);
      verifyNever(mockGeolocatorPlatform.checkPermission());
      expect(testee.isPermissionDenied, isFalse);
    });

    test('onResumed_whenJourneyActiveAndPermissionGrantedInSettings_thenEmitsFalse', () async {
      when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
      // Initially denied
      when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.denied);
      when(mockGeolocatorPlatform.requestPermission()).thenAnswer((_) async => LocationPermission.denied);

      rxMockJourney.add(createMockJourney(trainNumber: '1234'));
      await pumpEventQueue();
      expect(testee.isPermissionDenied, isTrue);

      // User returns from settings having granted permission
      when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.whileInUse);

      rxOnResumed.add(null);
      await pumpEventQueue();

      expect(testee.isPermissionDenied, isFalse);
    });

    test('onResumed_whenJourneyActiveAndPermissionRevokedInSettings_thenEmitsTrue', () async {
      when(mockRuFeatureProvider.isRuFeatureEnabled(RuFeatureKeys.warnapp)).thenAnswer((_) async => true);
      // Initially granted
      when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.whileInUse);

      rxMockJourney.add(createMockJourney(trainNumber: '1234'));
      await pumpEventQueue();
      expect(testee.isPermissionDenied, isFalse);

      // User returns from settings having revoked permission
      when(mockGeolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.denied);
      when(mockGeolocatorPlatform.requestPermission()).thenAnswer((_) async => LocationPermission.denied);

      rxOnResumed.add(null);
      await pumpEventQueue();

      expect(testee.isPermissionDenied, isTrue);
    });
  });
}
