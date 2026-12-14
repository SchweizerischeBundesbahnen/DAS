import 'package:app/pages/journey/journey_screen/header/view_model/connectivity_view_model.dart';
import 'package:app/sfera_testing/enabled/sfera_testing_view_model_impl.dart';
import 'package:core_data/component.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formation/component.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';
import 'package:sfera_testing/component.dart';

import 'sfera_testing_view_model_impl_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<SferaTestingRepository>(),
  MockSpec<SferaRepository>(),
  MockSpec<FormationRepository>(),
])
void main() {
  late SferaTestingViewModelImpl testee;
  late MockSferaTestingRepository mockSferaTestingRepo;
  late MockSferaRepository mockSferaRepo;
  late MockFormationRepository mockFormationRepo;
  late BehaviorSubject<SferaTestingEvent?> rxSferaTestingEvents;

  setUp(() async {
    mockSferaTestingRepo = MockSferaTestingRepository();
    mockSferaRepo = MockSferaRepository();
    mockFormationRepo = MockFormationRepository();
    rxSferaTestingEvents = BehaviorSubject.seeded(null);
    when(mockSferaTestingRepo.testingEvents).thenAnswer((_) => rxSferaTestingEvents.stream);

    testee = SferaTestingViewModelImpl(
      sferaTestingRepo: mockSferaTestingRepo,
      sferaRepo: mockSferaRepo,
      formationRepository: mockFormationRepo,
    );
    await pumpEventQueue();
  });

  tearDown(() {
    testee.dispose();
    rxSferaTestingEvents.close();
  });

  test('connectivityDisplayStatus_whenInitialized_thenEmitsNull', () async {
    // THEN
    expect(await testee.connectivityDisplayStatus.first, isNull);
  });

  test('connectivityDisplayStatus_whenConnectivityEventsAreReceived_thenEmitsMappedStatus', () async {
    // GIVEN
    final emitted = <ConnectivityDisplayStatus?>[];
    testee.connectivityDisplayStatus.listen(emitted.add);

    // WHEN
    for (final value in ['wifi', 'connected', 'disconnected', 'connectedWifi', 'unknown']) {
      rxSferaTestingEvents.add(SferaTestingEvent(name: 'connectivity', value: value));
      await pumpEventQueue();
    }

    // THEN
    expect(emitted, [
      null,
      ConnectivityDisplayStatus.connectedWifi,
      ConnectivityDisplayStatus.connected,
      ConnectivityDisplayStatus.disconnected,
      ConnectivityDisplayStatus.connectedWifi,
      null,
    ]);
  });

  test('warnappEvents_whenWarnEventsAreReceived_thenEmitsEachSignal', () async {
    // GIVEN
    var emitted = 0;
    testee.warnappEvents.listen((_) => emitted++);

    // WHEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'warn', value: 'true'));
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'warn', value: 'true'));
    await pumpEventQueue();

    // THEN
    expect(emitted, 2);
  });

  test('warnappEvents_whenOtherEventsAreReceived_thenEmitsNothing', () async {
    // GIVEN
    var emitted = 0;
    testee.warnappEvents.listen((_) => emitted++);

    // WHEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'koa', value: 'wait'));
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'connectivity', value: 'wifi'));
    await pumpEventQueue();

    // THEN
    expect(emitted, 0);
  });

  test('warnappEvents_whenListenerSubscribesAfterWarnEvent_thenDoesNotReplay', () async {
    // GIVEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'warn', value: 'true'));
    await pumpEventQueue();

    // WHEN
    var emitted = 0;
    final subscription = testee.warnappEvents.listen((_) => emitted++);
    await pumpEventQueue();

    // THEN
    expect(emitted, 0);
    await subscription.cancel();
  });

  test('formationEvent_whenTrainIsConnected_thenReloadsFormation', () async {
    // GIVEN
    final operatingDay = DateTime(2026, 1, 2);
    when(mockSferaRepo.connectedTrain).thenReturn(
      TrainIdentification(companyCode: '1085', trainNumber: '1234', date: DateTime(2026), operatingDay: operatingDay),
    );

    // WHEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'formation', value: ''));
    await pumpEventQueue();

    // THEN
    verify(mockFormationRepo.reloadFormation('1234', '1085', operatingDay)).called(1);
  });

  test('formationEvent_whenNoTrainIsConnected_thenDoesNotReloadFormation', () async {
    // GIVEN
    when(mockSferaRepo.connectedTrain).thenReturn(null);

    // WHEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'formation', value: ''));
    await pumpEventQueue();

    // THEN
    verifyNever(mockFormationRepo.reloadFormation(any, any, any));
  });
}
