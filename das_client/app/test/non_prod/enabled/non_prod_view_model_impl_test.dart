import 'package:app/pages/journey/journey_screen/header/view_model/connectivity_view_model.dart';
import 'package:app/non_prod/enabled/non_prod_view_model_impl.dart';
import 'package:core_data/component.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formation/component.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:non_prod/component.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

import 'non_prod_view_model_impl_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<UxTestingRepository>(),
  MockSpec<SferaRepository>(),
  MockSpec<FormationRepository>(),
])
void main() {
  late NonProdViewModelImpl testee;
  late MockUxTestingRepository mockUxTestingRepo;
  late MockSferaRepository mockSferaRepo;
  late MockFormationRepository mockFormationRepo;
  late BehaviorSubject<UxTestingEvent?> rxUxTestingEvents;

  setUp(() async {
    mockUxTestingRepo = MockUxTestingRepository();
    mockSferaRepo = MockSferaRepository();
    mockFormationRepo = MockFormationRepository();
    rxUxTestingEvents = BehaviorSubject.seeded(null);
    when(mockUxTestingRepo.events).thenAnswer((_) => rxUxTestingEvents.stream);

    testee = NonProdViewModelImpl(
      uxTestingRepo: mockUxTestingRepo,
      sferaRepo: mockSferaRepo,
      formationRepository: mockFormationRepo,
    );
    await pumpEventQueue();
  });

  tearDown(() {
    testee.dispose();
    rxUxTestingEvents.close();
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
      rxUxTestingEvents.add(UxTestingEvent(name: 'connectivity', value: value));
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

  test('warnappEvents_whenWarnEventIsReceived_thenEmitsWarnappEvent', () async {
    // GIVEN
    final emitted = <WarnappEvent>[];
    testee.warnappEvents.listen(emitted.add);

    // WHEN
    rxUxTestingEvents.add(UxTestingEvent(name: 'warn', value: 'true'));
    await pumpEventQueue();

    // THEN
    expect(emitted, hasLength(1));
  });

  test('warnappEvents_whenOtherEventsAreReceived_thenEmitsNothing', () async {
    // GIVEN
    final emitted = <WarnappEvent>[];
    testee.warnappEvents.listen(emitted.add);

    // WHEN
    rxUxTestingEvents.add(UxTestingEvent(name: 'koa', value: 'wait'));
    rxUxTestingEvents.add(UxTestingEvent(name: 'connectivity', value: 'wifi'));
    await pumpEventQueue();

    // THEN
    expect(emitted, isEmpty);
  });

  test('formationEvent_whenTrainIsConnected_thenReloadsFormation', () async {
    // GIVEN
    final operatingDay = DateTime(2026, 1, 2);
    when(mockSferaRepo.connectedTrain).thenReturn(
      TrainIdentification(companyCode: '1085', trainNumber: '1234', date: DateTime(2026), operatingDay: operatingDay),
    );

    // WHEN
    rxUxTestingEvents.add(UxTestingEvent(name: 'formation', value: ''));
    await pumpEventQueue();

    // THEN
    verify(mockFormationRepo.reloadFormation('1234', '1085', operatingDay)).called(1);
  });

  test('formationEvent_whenNoTrainIsConnected_thenDoesNotReloadFormation', () async {
    // GIVEN
    when(mockSferaRepo.connectedTrain).thenReturn(null);

    // WHEN
    rxUxTestingEvents.add(UxTestingEvent(name: 'formation', value: ''));
    await pumpEventQueue();

    // THEN
    verifyNever(mockFormationRepo.reloadFormation(any, any, any));
  });
}
