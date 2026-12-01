import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

import 'package:non_prod/component.dart';
import 'package:non_prod/src/repository/ux_testing_repository_impl.dart';

import 'ux_testing_repository_impl_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<SferaRepository>(),
])
void main() {
  late UxTestingRepository testee;
  late MockSferaRepository mockSferaRepo;
  late BehaviorSubject<GenericNetworkSpecificEvent?> rxGenericEvent;
  late List<UxTestingEvent?> emitted;

  GenericNetworkSpecificEvent uxTestingEvent(Map<String, String> parameters) =>
      GenericNetworkSpecificEvent(groupName: UxTestingRepositoryImpl.groupName, parameters: parameters);

  setUp(() async {
    mockSferaRepo = MockSferaRepository();
    rxGenericEvent = BehaviorSubject.seeded(null);
    when(mockSferaRepo.genericNetworkSpecificEventStream).thenAnswer((_) => rxGenericEvent.stream);

    testee = NonProdComponent.createRepository(sferaRepo: mockSferaRepo);
    emitted = [];
    testee.events.listen(emitted.add);
    await pumpEventQueue();
  });

  tearDown(() {
    testee.dispose();
    rxGenericEvent.close();
  });

  test('events_whenInitialized_thenEmitsNull', () {
    // THEN
    expect(emitted, isNotEmpty);
    expect(emitted, everyElement(isNull));
  });

  test('events_whenUxTestingEventIsReceived_thenEmitsEventPerParameterInFixedOrder', () async {
    // WHEN
    rxGenericEvent.add(uxTestingEvent({'formation': 'x', 'connectivity': 'wifi', 'warn': 'true', 'koa': 'wait'}));
    await pumpEventQueue();

    // THEN
    expect(emitted.nonNulls, [
      UxTestingEvent(name: 'koa', value: 'wait'),
      UxTestingEvent(name: 'warn', value: 'true'),
      UxTestingEvent(name: 'connectivity', value: 'wifi'),
      UxTestingEvent(name: 'formation', value: ''),
    ]);
  });

  test('events_whenUnknownParameterIsReceived_thenIgnoresParameter', () async {
    // WHEN
    rxGenericEvent.add(uxTestingEvent({'unknown': 'value', 'warn': 'true'}));
    await pumpEventQueue();

    // THEN
    expect(emitted.nonNulls, [UxTestingEvent(name: 'warn', value: 'true')]);
  });

  test('events_whenOtherGroupIsReceived_thenEmitsNothing', () async {
    // WHEN
    rxGenericEvent.add(GenericNetworkSpecificEvent(groupName: 'otherGroup', parameters: {'warn': 'true'}));
    await pumpEventQueue();

    // THEN
    expect(emitted.nonNulls, isEmpty);
  });

  test('events_whenSferaEmitsNull_thenEmitsNull', () async {
    // GIVEN
    rxGenericEvent.add(uxTestingEvent({'warn': 'true'}));
    await pumpEventQueue();

    // WHEN
    rxGenericEvent.add(null);
    await pumpEventQueue();

    // THEN
    expect(emitted.last, isNull);
  });

  test('events_whenNewListenerSubscribes_thenReplaysLatestEvent', () async {
    // GIVEN
    rxGenericEvent.add(uxTestingEvent({'koa': 'call'}));
    await pumpEventQueue();

    // WHEN
    final latest = await testee.events.first;

    // THEN
    expect(latest, UxTestingEvent(name: 'koa', value: 'call'));
  });

  test('dispose_whenCalled_thenCancelsSferaSubscription', () async {
    // WHEN
    testee.dispose();

    // THEN
    expect(rxGenericEvent.hasListener, isFalse);
  });
}
