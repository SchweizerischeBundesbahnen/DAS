import 'package:core_data/component.dart';
import 'package:customer_oriented_departure/component.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:sfera_testing/component.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

import 'mock_customer_oriented_departure_repository_impl_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<SferaRepository>(),
  MockSpec<SferaTestingRepository>(),
])
void main() {
  const trainNumber = '1234';

  late CustomerOrientedDepartureRepository testee;
  late MockSferaRepository mockSferaRepo;
  late MockSferaTestingRepository mockSferaTestingRepo;
  late BehaviorSubject<SferaTestingEvent?> rxSferaTestingEvents;
  late BehaviorSubject<SferaRemoteRepositoryState> rxSferaState;
  late BehaviorSubject<Journey?> rxJourney;
  late bool isCustomerOrientedDepartureEnabled;
  late List<CustomerOrientedDeparture> emitted;

  final journey = Journey(
    metadata: Metadata(
      trainIdentification: TrainIdentification(companyCode: '1085', trainNumber: trainNumber, date: DateTime(2026)),
    ),
    data: [],
  );

  CustomerOrientedDeparture departure(CustomerOrientedDepartureStatus status) =>
      CustomerOrientedDeparture(trainNumber: trainNumber, status: status);

  setUp(() async {
    mockSferaRepo = MockSferaRepository();
    mockSferaTestingRepo = MockSferaTestingRepository();
    rxSferaTestingEvents = BehaviorSubject.seeded(null);
    rxSferaState = BehaviorSubject.seeded(.connected);
    rxJourney = BehaviorSubject.seeded(journey);
    isCustomerOrientedDepartureEnabled = true;
    when(mockSferaTestingRepo.testingEvents).thenAnswer((_) => rxSferaTestingEvents.stream);
    when(mockSferaRepo.stateStream).thenAnswer((_) => rxSferaState.stream);
    when(mockSferaRepo.journeyStream).thenAnswer((_) => rxJourney.stream);

    testee = SferaTestingComponent.createCustomerOrientedDepartureRepository(
      sferaRepository: mockSferaRepo,
      sferaTestingRepository: mockSferaTestingRepo,
      isCustomerOrientedDepartureEnabled: () async => isCustomerOrientedDepartureEnabled,
    );
    emitted = [];
    testee.customerOrientedDeparture.listen(emitted.add);
    await pumpEventQueue();
  });

  tearDown(() {
    testee.dispose();
    rxSferaTestingEvents.close();
    rxSferaState.close();
    rxJourney.close();
  });

  test('customerOrientedDeparture_whenKoaEventsAreReceived_thenEmitsMappedStatus', () async {
    // WHEN
    for (final value in ['wait', 'waitCancelled', 'waitHide', 'call', 'unknown']) {
      rxSferaTestingEvents.add(SferaTestingEvent(name: 'koa', value: value));
      await pumpEventQueue();
    }

    // THEN
    expect(emitted, [
      departure(.wait),
      departure(.ready),
      departure(.departure),
      departure(.call),
      departure(.departure),
    ]);
  });

  test('customerOrientedDeparture_whenFeatureIsDisabled_thenEmitsNothing', () async {
    // GIVEN
    isCustomerOrientedDepartureEnabled = false;

    // WHEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'koa', value: 'wait'));
    await pumpEventQueue();

    // THEN
    expect(emitted, isEmpty);
  });

  test('customerOrientedDeparture_whenOtherEventIsReceived_thenEmitsNothing', () async {
    // WHEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'warn', value: 'true'));
    await pumpEventQueue();

    // THEN
    expect(emitted, isEmpty);
  });

  test('customerOrientedDeparture_whenNoTrainIsLoaded_thenEmitsNothing', () async {
    // GIVEN
    rxJourney.add(null);
    await pumpEventQueue();

    // WHEN
    rxSferaTestingEvents.add(SferaTestingEvent(name: 'koa', value: 'wait'));
    await pumpEventQueue();

    // THEN
    expect(emitted, isEmpty);
  });

  test('customerOrientedDeparture_whenSferaDisconnects_thenEmitsDeparture', () async {
    // WHEN
    rxSferaState.add(.disconnected);
    await pumpEventQueue();

    // THEN
    expect(emitted, [departure(.departure)]);
  });
}
