import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:sfera_testing/component.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

import 'sfera_testing_repository_impl_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<SferaRepository>(),
])
void main() {
  late SferaTestingRepository testee;
  late MockSferaRepository mockSferaRepo;
  late BehaviorSubject<GenericNetworkSpecificEvent?> rxGenericEvent;
  late List<SferaTestingEvent?> emitted;

  GenericNetworkSpecificEvent uxTestingEvent(Map<String, String> parameters) =>
      GenericNetworkSpecificEvent(groupName: 'uxTesting', parameters: parameters);

  setUp(() async {
    mockSferaRepo = MockSferaRepository();
    rxGenericEvent = BehaviorSubject.seeded(null);
    when(mockSferaRepo.genericNetworkSpecificEventStream).thenAnswer((_) => rxGenericEvent.stream);

    testee = SferaTestingComponent.createSferaTestingRepository(sferaRepo: mockSferaRepo);
    emitted = [];
    testee.testingEvents.listen(emitted.add);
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
      SferaTestingEvent(name: 'koa', value: 'wait'),
      SferaTestingEvent(name: 'warn', value: 'true'),
      SferaTestingEvent(name: 'connectivity', value: 'wifi'),
      SferaTestingEvent(name: 'formation', value: ''),
    ]);
  });

  test('events_whenUnknownParameterIsReceived_thenIgnoresParameter', () async {
    // WHEN
    rxGenericEvent.add(uxTestingEvent({'unknown': 'value', 'warn': 'true'}));
    await pumpEventQueue();

    // THEN
    expect(emitted.nonNulls, [SferaTestingEvent(name: 'warn', value: 'true')]);
  });

  test('events_whenOtherGroupIsReceived_thenEmitsNothing', () async {
    // WHEN
    rxGenericEvent.add(GenericNetworkSpecificEvent(groupName: 'otherGroup', parameters: {'warn': 'true'}));
    await pumpEventQueue();

    // THEN
    expect(emitted.nonNulls, isEmpty);
  });

  test('events_whenNoRecognizedParameterIsReceived_thenPreservesLatestEvent', () async {
    // GIVEN
    rxGenericEvent.add(uxTestingEvent({'koa': 'call'}));
    await pumpEventQueue();
    final previousEventCount = emitted.length;

    // WHEN
    rxGenericEvent.add(uxTestingEvent({'unknown': 'value'}));
    await pumpEventQueue();

    // THEN
    expect(emitted, hasLength(previousEventCount));
    expect(await testee.testingEvents.first, SferaTestingEvent(name: 'koa', value: 'call'));
  });

  test('warnappEventStream_whenWarningMessagesAreReceived_thenEmitsEachSignal', () async {
    // GIVEN
    var signals = 0;
    final subscription = testee.warnappEvents.listen((_) => signals++);

    // WHEN
    for (var i = 0; i < 2; i++) {
      rxGenericEvent.add(
        GenericNetworkSpecificEvent(groupName: 'warnAppMsg', parameters: {'message': 'warn', 'koa': 'call'}),
      );
    }
    await pumpEventQueue();

    // THEN
    expect(signals, 2);
    expect(emitted.nonNulls, isEmpty);
    await subscription.cancel();
  });

  test('warnappEventStream_whenOtherGroupsOrDisconnectAreReceived_thenDoesNotEmit', () async {
    // GIVEN
    var signals = 0;
    final subscription = testee.warnappEvents.listen((_) => signals++);

    // WHEN
    rxGenericEvent.add(uxTestingEvent({'warn': 'true'}));
    rxGenericEvent.add(GenericNetworkSpecificEvent(groupName: 'otherGroup', parameters: {'message': 'warn'}));
    rxGenericEvent.add(null);
    await pumpEventQueue();

    // THEN
    expect(signals, 0);
    await subscription.cancel();
  });

  test('warnappEventStream_whenListenerSubscribesAfterWarning_thenDoesNotReplay', () async {
    // GIVEN
    rxGenericEvent.add(GenericNetworkSpecificEvent(groupName: 'warnAppMsg', parameters: {'message': 'warn'}));
    await pumpEventQueue();

    // WHEN
    var signals = 0;
    final subscription = testee.warnappEvents.listen((_) => signals++);
    await pumpEventQueue();

    // THEN
    expect(signals, 0);
    await subscription.cancel();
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
    final latest = await testee.testingEvents.first;

    // THEN
    expect(latest, SferaTestingEvent(name: 'koa', value: 'call'));
  });

  test('dispose_whenCalled_thenCancelsSferaSubscription', () async {
    // WHEN
    testee.dispose();

    // THEN
    expect(rxGenericEvent.hasListener, isFalse);
  });
}
