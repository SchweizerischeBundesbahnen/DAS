import 'package:collection/collection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sfera/component.dart';
import 'package:sfera/src/data/dto/departure_dispatch_notification_event_dto.dart';

import '../../../util/test_journey/test_journey_skeleton.dart';
import '../../../util/test_util.dart';

void main() {
  late List<TestJourney> allTestJourneys;
  setUpAll(() {
    allTestJourneys = TestJourneyRepository.getFromClientTestResources().toList(growable: false);
  });

  Journey getJourney(String trainNumber, {int? relatedTrainInfoEventId}) {
    bool journeyNameAndEventMatches(TestJourney journey) =>
        journey.name == trainNumber && relatedTrainInfoEventId?.toString() == journey.eventName;

    return allTestJourneys.firstWhere(journeyNameAndEventMatches).journey;
  }

  TestJourneySkeleton getJourneySkeleton(String trainNumber, {int? relatedTrainInfoEventId}) {
    bool journeyNameAndEventMatches(TestJourney journey) =>
        journey.name == trainNumber && relatedTrainInfoEventId?.toString() == journey.eventName;

    return allTestJourneys.firstWhere(journeyNameAndEventMatches).skeleton;
  }

  void checkDepartureDispatchNotification(
    String trainNumber,
    int relatedTrainInfoEventId,
    DepartureDispatchNotificationType notificationType,
  ) {
    final skeleton = getJourneySkeleton(trainNumber, relatedTrainInfoEventId: relatedTrainInfoEventId);
    expect(skeleton.validate(), true);

    final nspEvent = skeleton.journeyEvent!.payload.networkSpecificEvent;
    expect(nspEvent, isA<DepartureDispatchNotificationEventDto>());

    final event = nspEvent as DepartureDispatchNotificationEventDto;
    expect(event.message.unwrapped.type, notificationType);
  }

  test('returns null delay when delay is missing in event', () {
    final journey = getJourney('T8');
    expect(journey.valid, true);

    final delay = journey.metadata.delay;

    expect(delay, isNull);
  });

  test('return valid delay when location and delay are given', () {
    final journey = getJourney('T9999', relatedTrainInfoEventId: 2000);
    expect(journey.valid, true);

    final delay = journey.metadata.delay;

    expect(delay, isNotNull);
    final delayValue = delay!.value;
    expect(delayValue, Duration(seconds: 30));

    final location = delay.location;
    expect(location, 'T9999_1500.0');
  });

  test('Test invalid journey on SP missing', () async {
    final journey = TestJourneyRepository.partialJourney('T9999', maxSpCount: 4).journey;

    expect(journey.valid, false);
  });

  test('Test service point names are resolved correctly', () async {
    final journey = getJourney('T9999');

    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);

    expect(journey.valid, true);
    expect(servicePoints, hasLength(6));
    expect(servicePoints[0].name, 'Bahnhof A');
    expect(servicePoints[1].name, 'Haltestelle B');
    expect(servicePoints[2].name, 'Halt auf Verlangen C');
    expect(servicePoints[3].name, 'Klammerbahnhof D');
    expect(servicePoints[4].name, 'Klammerbahnhof D1');
    expect(servicePoints[5].name, 'Bahnhof E');
  });

  test('Test journey data types correctly generated', () async {
    final journey = getJourney('T9999');

    expect(journey.valid, true);
    expect(journey.data, hasLength(29));

    // segment 1
    expect(journey.data[0], TypeMatcher<ServicePoint>());
    expect(journey.data[1], TypeMatcher<CommunicationNetworkChange>());
    expect(journey.data[2], TypeMatcher<CommunicationNetworkChange>());
    expect(journey.data[3], TypeMatcher<CommunicationNetworkChange>());
    expect(journey.data[4], TypeMatcher<Signal>());
    expect(journey.data[5], TypeMatcher<CurvePoint>());
    expect(journey.data[6], TypeMatcher<Signal>());
    expect(journey.data[7], TypeMatcher<Signal>());
    expect(journey.data[8], TypeMatcher<ConnectionTrack>());
    expect(journey.data[9], TypeMatcher<CommunicationNetworkChange>());
    // segment 2
    expect(journey.data[10], TypeMatcher<CABSignaling>());
    expect(journey.data[11], TypeMatcher<Signal>());
    expect(journey.data[12], TypeMatcher<ServicePoint>());
    expect(journey.data[13], TypeMatcher<Signal>());
    expect(journey.data[14], TypeMatcher<CurvePoint>());
    expect(journey.data[15], TypeMatcher<ConnectionTrack>());
    // segment 3
    expect(journey.data[16], TypeMatcher<CurvePoint>());
    expect(journey.data[17], TypeMatcher<ConnectionTrack>());
    expect(journey.data[18], TypeMatcher<ServicePoint>());
    expect(journey.data[19], TypeMatcher<CurvePoint>());
    expect(journey.data[20], TypeMatcher<Signal>());
    // segment 4
    expect(journey.data[21], TypeMatcher<SpeedChange>());
    expect(journey.data[22], TypeMatcher<CABSignaling>());
    expect(journey.data[23], TypeMatcher<ServicePoint>());
    expect(journey.data[24], TypeMatcher<SpeedChange>());
    expect(journey.data[25], TypeMatcher<Signal>());
    // segment 5
    expect(journey.data[26], TypeMatcher<ServicePoint>());
    expect(journey.data[27], TypeMatcher<Signal>());
    expect(journey.data[28], TypeMatcher<ServicePoint>());
  });

  test('Test kilometre are parsed correctly', () async {
    final journey = getJourney('T9999');

    expect(journey.valid, true);
    expect(journey.data, hasLength(29));

    // segment 1
    expect((journey.data[0] as JourneyPoint).kilometre[0], 0.19);
    expect((journey.data[0] as JourneyPoint).kilometre[1], 2.0);
    expect((journey.data[1] as JourneyPoint).kilometre[0], 0.2);
    expect((journey.data[2] as JourneyPoint).kilometre[0], 0.35);
    expect((journey.data[3] as JourneyPoint).kilometre[0], 0.4);
    expect((journey.data[4] as JourneyPoint).kilometre[0], 0.5);
    expect((journey.data[5] as JourneyPoint).kilometre[0], 0.6);
    expect((journey.data[6] as JourneyPoint).kilometre[0], 0.7);
    expect((journey.data[7] as JourneyPoint).kilometre[0], 0.75);
    expect((journey.data[8] as JourneyPoint).kilometre[0], 0.8);
    expect((journey.data[9] as JourneyPoint).kilometre[0], 0.95);

    // segment 2
    expect((journey.data[10] as JourneyPoint).kilometre[0], 1.2);
    expect((journey.data[11] as JourneyPoint).kilometre[0], 1.2);
    expect((journey.data[12] as JourneyPoint).kilometre[0], 1.5);
    expect((journey.data[13] as JourneyPoint).kilometre[0], 1.7);
    expect((journey.data[14] as JourneyPoint).kilometre[0], 1.8);
    expect((journey.data[15] as JourneyPoint).kilometre[0], 1.9);

    // segment 3
    expect((journey.data[16] as JourneyPoint).kilometre[0], 2.1);
    expect((journey.data[17] as JourneyPoint).kilometre[0], 2.2);
    expect((journey.data[18] as JourneyPoint).kilometre[0], 2.4);
    expect((journey.data[19] as JourneyPoint).kilometre[0], 2.5);
    expect((journey.data[20] as JourneyPoint).kilometre[0], 2.6);

    // segment 4
    expect((journey.data[21] as JourneyPoint).kilometre[0], 3.5);
    expect((journey.data[22] as JourneyPoint).kilometre[0], 3.6);
    expect((journey.data[23] as JourneyPoint).kilometre[0], 3.7);
    expect((journey.data[23] as JourneyPoint).kilometre[1], 0.0);
    expect((journey.data[24] as JourneyPoint).kilometre[0], 0.1);
    expect((journey.data[25] as JourneyPoint).kilometre[0], 0.3);

    // segment 5
    expect((journey.data[26] as JourneyPoint).kilometre[0], 0.6);
    expect((journey.data[27] as JourneyPoint).kilometre[0], 0.9);
    expect((journey.data[28] as JourneyPoint).kilometre[0], 1.1);
  });

  test('Test order is generated correctly', () async {
    final journey = getJourney('T9999');

    expect(journey.valid, true);
    expect(journey.data, hasLength(29));

    // segment 1
    expect(journey.data[0].order, 000200);
    expect(journey.data[1].order, 000200);
    expect(journey.data[2].order, 000300);
    expect(journey.data[3].order, 000400);
    expect(journey.data[4].order, 000500);
    expect(journey.data[5].order, 000600);
    expect(journey.data[6].order, 000700);
    expect(journey.data[7].order, 000750);
    expect(journey.data[8].order, 000800);
    expect(journey.data[9].order, 000950);
    // segment 2
    expect(journey.data[10].order, 100200);
    expect(journey.data[11].order, 100200);
    expect(journey.data[12].order, 100500);
    expect(journey.data[13].order, 100700);
    expect(journey.data[14].order, 100800);
    expect(journey.data[15].order, 100900);
    // segment 3
    expect(journey.data[16].order, 200100);
    expect(journey.data[17].order, 200200);
    expect(journey.data[18].order, 200400);
    expect(journey.data[19].order, 200500);
    expect(journey.data[20].order, 200600);
    // segment 4
    expect(journey.data[21].order, 300500);
    expect(journey.data[22].order, 300600);
    expect(journey.data[23].order, 300700);
    expect(journey.data[24].order, 300800);
    expect(journey.data[25].order, 300900);
    // segment 5
    expect(journey.data[26].order, 400300);
    expect(journey.data[27].order, 400600);
    expect(journey.data[28].order, 400800);
  });

  test('Test track equipment is generated correctly', () async {
    final journey = getJourney('T1');

    expect(journey.valid, true);
    expect(journey.metadata.nonStandardTrackEquipmentSegments, hasLength(7));

    expect(
      journey.metadata.nonStandardTrackEquipmentSegments[0].type,
      TrackEquipmentType.etcsL2ExtSpeedReversingPossible,
    );
    expect(journey.metadata.nonStandardTrackEquipmentSegments[0].startOrder, isNull);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[0].endOrder, 1600);
    expect(
      journey.metadata.nonStandardTrackEquipmentSegments[1].type,
      TrackEquipmentType.etcsL1ls2TracksWithSingleTrackEquipment,
    );
    expect(journey.metadata.nonStandardTrackEquipmentSegments[1].startOrder, 1700);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[1].endOrder, 2300);
    expect(
      journey.metadata.nonStandardTrackEquipmentSegments[2].type,
      TrackEquipmentType.etcsL2ConvSpeedReversingImpossible,
    );
    expect(journey.metadata.nonStandardTrackEquipmentSegments[2].startOrder, 102500);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[2].endOrder, 103700);
    expect(
      journey.metadata.nonStandardTrackEquipmentSegments[3].type,
      TrackEquipmentType.etcsL2ExtSpeedReversingPossible,
    );
    expect(journey.metadata.nonStandardTrackEquipmentSegments[3].startOrder, 103700);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[3].endOrder, 307000);
    expect(
      journey.metadata.nonStandardTrackEquipmentSegments[4].type,
      TrackEquipmentType.etcsL2ConvSpeedReversingImpossible,
    );
    expect(journey.metadata.nonStandardTrackEquipmentSegments[4].startOrder, 307000);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[4].endOrder, 307800);
    expect(
      journey.metadata.nonStandardTrackEquipmentSegments[5].type,
      TrackEquipmentType.etcsL2ExtSpeedReversingImpossible,
    );
    expect(journey.metadata.nonStandardTrackEquipmentSegments[5].startOrder, 409200);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[5].endOrder, 410200);
    expect(
      journey.metadata.nonStandardTrackEquipmentSegments[6].type,
      TrackEquipmentType.etcsL2ExtSpeedReversingPossible,
    );
    expect(journey.metadata.nonStandardTrackEquipmentSegments[6].startOrder, 410200);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[6].endOrder, isNull);
  });

  test('Test speed change on CAB signaling end is generated correctly', () async {
    final journey = TestJourneyRepository.partialJourney('T1').journey;

    expect(journey.valid, true);

    final cabSignaling = journey.data.where((it) => it.dataType == .cabSignaling).cast<CABSignaling>();
    final endSignaling = cabSignaling.where((signaling) => signaling.isEnd).toList();

    expect(endSignaling, hasLength(2));
    expect(journey.metadata.lineSpeeds[endSignaling[0].order], isNotNull);
    expect(journey.metadata.lineSpeeds[endSignaling[1].order], isNotNull);
    final speedSignal0 = journey.metadata.lineSpeeds[endSignaling[0].order]!.first;
    _checkTrainSeriesSpeed<SingleSpeed>(speedSignal0, expected: '55', trainSeries: .R, brakeSeries: 115);
    final speedSignal1 = journey.metadata.lineSpeeds[endSignaling[1].order]!.first;
    _checkTrainSeriesSpeed<SingleSpeed>(speedSignal1, expected: '80', trainSeries: .R, brakeSeries: 115);
  });

  test('Test single track without block is generated correctly', () async {
    final journey = getJourney('T10');

    expect(journey.valid, true);
    expect(journey.metadata.nonStandardTrackEquipmentSegments, hasLength(1));

    expect(journey.metadata.nonStandardTrackEquipmentSegments[0].type, TrackEquipmentType.etcsL1lsSingleTrackNoBlock);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[0].startOrder, 0);
    expect(journey.metadata.nonStandardTrackEquipmentSegments[0].endOrder, 5000);
  });

  test('Test signals are parsed correctly', () async {
    final journey = getJourney('T9999');
    final signals = journey.data.where((it) => it.dataType == .signal).cast<Signal>().toList();

    expect(journey.valid, true);
    expect(signals, hasLength(8));
    expect(signals[0].visualIdentifier, 'B1');
    expect(signals[0].functions, hasLength(1));
    expect(signals[0].functions[0], SignalFunction.block);
    expect(signals[1].visualIdentifier, 'S1');
    expect(signals[1].functions, hasLength(2));
    expect(signals[1].functions[0], SignalFunction.block);
    expect(signals[1].functions[1], SignalFunction.laneChange);
    expect(signals[2].visualIdentifier, 'S1A');
    expect(signals[2].functions, hasLength(1));
    expect(signals[2].functions[0], SignalFunction.lockingOutSignal);
    expect(signals[3].visualIdentifier, 'E1');
    expect(signals[3].functions, hasLength(1));
    expect(signals[3].functions[0], SignalFunction.entry);
    expect(signals[4].visualIdentifier, 'A1');
    expect(signals[4].functions, hasLength(1));
    expect(signals[4].functions[0], SignalFunction.exit);
    expect(signals[5].visualIdentifier, 'AB1');
    expect(signals[5].functions, hasLength(1));
    expect(signals[5].functions[0], SignalFunction.intermediate);
    expect(signals[6].visualIdentifier, 'D1');
    expect(signals[6].functions, hasLength(1));
    expect(signals[6].functions[0], SignalFunction.protection);
    expect(signals[7].visualIdentifier, 'BAB1');
    expect(signals[7].functions, hasLength(2));
    expect(signals[7].functions[0], SignalFunction.block);
    expect(signals[7].functions[1], SignalFunction.intermediate);
  });

  test('Test curvePoint are generated correctly', () async {
    final journey = getJourney('T9999');
    final curvePoints = journey.data.where((it) => it.dataType == .curvePoint).cast<CurvePoint>().toList();

    expect(journey.valid, true);
    expect(curvePoints, hasLength(4));
    expect(curvePoints.where((c) => c.curvePointType == CurvePointType.end), isEmpty);
    expect(curvePoints[0].curvePointType, CurvePointType.begin);
    expect(curvePoints.where((c) => c.curvePointType == .end), isEmpty);
    expect(curvePoints[0].curveType, CurveType.curve);
    expect(curvePoints[0].comment, 'Kurve 1 comment');
    expect(curvePoints[1].curvePointType, CurvePointType.begin);
    expect(curvePoints[1].curveType, CurveType.curve);
    expect(curvePoints[1].comment, 'Kurve 1 after comment');
    expect(curvePoints[2].curvePointType, CurvePointType.begin);
    expect(curvePoints[2].curveType, CurveType.stationExitCurve);
    expect(curvePoints[2].comment, 'Kurve 5 after stop');
    expect(curvePoints[3].curvePointType, CurvePointType.begin);
    expect(curvePoints[3].curveType, CurveType.curveAfterHalt);
    expect(curvePoints[3].comment, 'Kurve 5 after stop');
  });

  test('Test summarized speeds are generated correctly', () async {
    final journey = getJourney('T5');
    final curvePoints = journey.data.where((it) => it.dataType == .curvePoint).cast<CurvePoint>().toList();

    expect(journey.valid, true);
    expect(curvePoints, hasLength(4));
    expect(curvePoints[0].curvePointType, CurvePointType.begin);
    expect(curvePoints[1].curvePointType, CurvePointType.begin);
    expect(curvePoints[2].curvePointType, CurvePointType.begin);
    expect(curvePoints[3].curvePointType, CurvePointType.summarized);
    expect(curvePoints[3].localSpeeds, hasLength(4));
    expect(curvePoints[3].localSpeeds!.elementAt(0).speed, isA<SummarizedCurvesSpeed>());
    expect(curvePoints[3].localSpeeds!.elementAt(0).speed.isIllegal, false);
    expect(
      (curvePoints[3].localSpeeds!.elementAt(0).speed as SummarizedCurvesSpeed).speeds[0],
      SingleSpeed(value: '50'),
    );
    expect(
      (curvePoints[3].localSpeeds!.elementAt(0).speed as SummarizedCurvesSpeed).speeds[1],
      SingleSpeed(value: '30'),
    );
    expect(
      (curvePoints[3].localSpeeds!.elementAt(0).speed as SummarizedCurvesSpeed).speeds[2],
      SingleSpeed(value: '91'),
    );
    expect(curvePoints[3].localSpeeds!.elementAt(1).speed, isA<SummarizedCurvesSpeed>());
    expect(curvePoints[3].localSpeeds!.elementAt(2).speed, isA<SummarizedCurvesSpeed>());
    expect(curvePoints[3].localSpeeds!.elementAt(3).speed, isA<SummarizedCurvesSpeed>());
    expect(curvePoints[3].localSpeeds!.elementAt(3).speed.isIllegal, true);
    expect(
      (curvePoints[3].localSpeeds!.elementAt(3).speed as SummarizedCurvesSpeed).speeds[1],
      SingleSpeed(value: 'XX'),
    );
    expect(
      (curvePoints[3].localSpeeds!.elementAt(3).speed as SummarizedCurvesSpeed).speeds[2],
      SingleSpeed(value: 'XX'),
    );
  });

  test('Test stop on demand is parsed correctly', () async {
    final journey = getJourney('T9999');
    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);

    expect(journey.valid, true);
    expect(servicePoints, hasLength(6));
    expect(servicePoints[0].mandatoryStop, true);
    expect(servicePoints[1].mandatoryStop, true);
    expect(servicePoints[2].mandatoryStop, false);
    expect(servicePoints[3].mandatoryStop, true);
    expect(servicePoints[4].mandatoryStop, true);
    expect(servicePoints[5].mandatoryStop, true);
  });

  test('Test passing point is parsed correctly', () async {
    final journey = getJourney('T9999');
    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);

    expect(journey.valid, true);
    expect(servicePoints, hasLength(6));
    expect(servicePoints[0].isStop, true);
    expect(servicePoints[1].isStop, false);
    expect(servicePoints[2].isStop, true);
    expect(servicePoints[3].isStop, true);
    expect(servicePoints[4].isStop, true);
    expect(servicePoints[5].isStop, true);
  });

  test('Test station point is parsed correctly', () async {
    final journey = getJourney('T9999');
    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);

    expect(journey.valid, true);
    expect(servicePoints, hasLength(6));
    expect(servicePoints[0].isStation, true);
    expect(servicePoints[1].isStation, true);
    expect(servicePoints[2].isStation, false);
    expect(servicePoints[3].isStation, true);
    expect(servicePoints[4].isStation, true);
    expect(servicePoints[5].isStation, true);
  });

  test('Test bracket stations is parsed correctly', () async {
    final journey = getJourney('T9999');
    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);

    expect(journey.valid, true);
    expect(servicePoints, hasLength(6));
    expect(servicePoints[0].bracketMainStation, isNull);
    expect(servicePoints[1].bracketMainStation, isNull);
    expect(servicePoints[2].bracketMainStation, isNull);
    expect(servicePoints[3].bracketMainStation, isNotNull);
    expect(servicePoints[3].bracketMainStation!.abbreviation, 'D');
    expect(servicePoints[4].bracketMainStation, isNotNull);
    expect(servicePoints[4].bracketMainStation!.abbreviation, 'D');
    expect(servicePoints[5].bracketMainStation, isNull);
  });

  test('Test protection section is parsed correctly', () async {
    final journey = TestJourneyRepository.partialJourney('T3').journey;
    final protectionSections = journey.data
        .where((it) => it.dataType == .protectionSection)
        .cast<ProtectionSection>()
        .toList();

    expect(journey.valid, true);
    expect(protectionSections, hasLength(6));
    expect(protectionSections[0].isLong, true);
    expect(protectionSections[0].isOptional, true);
    expect(protectionSections[1].isLong, true);
    expect(protectionSections[1].isOptional, false);
    expect(protectionSections[2].isLong, true);
    expect(protectionSections[2].isOptional, true);
    expect(protectionSections[3].isLong, true);
    expect(protectionSections[3].isOptional, true);
    expect(protectionSections[4].isLong, false);
    expect(protectionSections[4].isOptional, true);
    expect(protectionSections[5].isLong, false);
    expect(protectionSections[5].isOptional, false);
  });

  test('Test additional speed restriction is parsed correctly no items between', () async {
    final journey = getJourney('T3');
    final speedRestrictions = journey.data
        .where((it) => it.dataType == .additionalSpeedRestriction)
        .cast<AdditionalSpeedRestrictionData>()
        .toList();

    expect(journey.valid, true);
    expect(speedRestrictions, hasLength(7));
    expect(speedRestrictions[0].speed, 60);
    expect(speedRestrictions[0].kmFrom, 64.2);
    expect(speedRestrictions[0].kmTo, 63.2);
    expect(speedRestrictions[0].order, 700);
    expect(speedRestrictions[0].restrictions, hasLength(1));
    expect(speedRestrictions[0].restrictions[0].kmFrom, 64.2);
    expect(speedRestrictions[0].restrictions[0].kmTo, 63.2);
    expect(speedRestrictions[0].restrictions[0].orderFrom, 700);
    expect(speedRestrictions[0].restrictions[0].orderTo, 800);
    expect(speedRestrictions[0].restrictions[0].speed, 60);
    expect(speedRestrictions[0].restrictions[0].restrictionFrom, DateTime.parse('2022-01-01T00:00:00Z'));
    expect(speedRestrictions[0].restrictions[0].restrictionUntil, DateTime.parse('2060-01-01T00:00:00Z'));
    expect(speedRestrictions[0].restrictions[0].reason?.de, 'Schutz Personal');

    expect(journey.metadata.additionalSpeedRestrictions, hasLength(7));
    expect(journey.metadata.additionalSpeedRestrictions[0].kmFrom, 64.2);
    expect(journey.metadata.additionalSpeedRestrictions[0].kmTo, 63.2);
    expect(journey.metadata.additionalSpeedRestrictions[0].orderFrom, 700);
    expect(journey.metadata.additionalSpeedRestrictions[0].orderTo, 800);
    expect(journey.metadata.additionalSpeedRestrictions[0].speed, 60);
    expect(journey.metadata.additionalSpeedRestrictions[0].restrictionFrom, DateTime.parse('2022-01-01T00:00:00Z'));
    expect(journey.metadata.additionalSpeedRestrictions[0].restrictionUntil, DateTime.parse('2060-01-01T00:00:00Z'));
    expect(journey.metadata.additionalSpeedRestrictions[0].reason?.de, 'Schutz Personal');
  });

  test('Test additional speed restriction out of journey times are filtered correctly', () async {
    final journey = getJourney('T3');
    final speedRestrictions = journey.data
        .where((it) => it.dataType == .additionalSpeedRestriction)
        .cast<AdditionalSpeedRestrictionData>()
        .toList();

    expect(journey.valid, true);
    expect(speedRestrictions, hasLength(7)); // other two restrictions are out of journey times

    expect(journey.metadata.additionalSpeedRestrictions, hasLength(7));
  });

  test('Test additional speed restriction is parsed correctly over multiple segments', () async {
    final journey = getJourney('T2');
    final speedRestrictions = journey.data
        .where((it) => it.dataType == .additionalSpeedRestriction)
        .cast<AdditionalSpeedRestrictionData>()
        .toList();

    expect(journey.valid, true);
    expect(speedRestrictions, hasLength(2));
    expect(speedRestrictions[0].restrictions, hasLength(1));
    expect(speedRestrictions[0].restrictions[0].kmFrom, 64.2);
    expect(speedRestrictions[0].restrictions[0].kmTo, 47.2);
    expect(speedRestrictions[0].restrictions[0].orderFrom, 700);
    expect(speedRestrictions[0].restrictions[0].orderTo, 206800);
    expect(speedRestrictions[0].restrictions[0].speed, 60);
    expect(speedRestrictions[0].order, 700);
    expect(speedRestrictions[1].restrictions[0].kmFrom, 64.2);
    expect(speedRestrictions[1].restrictions[0].kmTo, 47.2);
    expect(speedRestrictions[1].restrictions[0].orderFrom, 700);
    expect(speedRestrictions[1].restrictions[0].orderTo, 206800);
    expect(speedRestrictions[1].restrictions[0].speed, 60);
    expect(speedRestrictions[1].order, 206800);

    expect(journey.metadata.additionalSpeedRestrictions, hasLength(1));
    expect(journey.metadata.additionalSpeedRestrictions[0].kmFrom, 64.2);
    expect(journey.metadata.additionalSpeedRestrictions[0].kmTo, 47.2);
    expect(journey.metadata.additionalSpeedRestrictions[0].orderFrom, 700);
    expect(journey.metadata.additionalSpeedRestrictions[0].orderTo, 206800);
    expect(journey.metadata.additionalSpeedRestrictions[0].speed, 60);
  });

  test('Test additional speed restriction without a date', () async {
    final journey = getJourney('T2');
    final speedRestrictions = journey.data
        .where((it) => it.dataType == .additionalSpeedRestriction)
        .cast<AdditionalSpeedRestrictionData>()
        .toList();

    expect(journey.valid, true);
    expect(speedRestrictions, hasLength(2));
    expect(speedRestrictions[0].restrictions, hasLength(1));
    expect(speedRestrictions[0].restrictions[0].restrictionFrom, isNull);
    expect(speedRestrictions[0].restrictions[0].restrictionUntil, isNull);
    expect(speedRestrictions[0].order, 700);
    expect(speedRestrictions[1].restrictions, hasLength(1));
    expect(speedRestrictions[1].restrictions[0].restrictionFrom, isNull);
    expect(speedRestrictions[1].restrictions[0].restrictionUntil, isNull);
    expect(speedRestrictions[1].order, 206800);

    expect(journey.metadata.additionalSpeedRestrictions, hasLength(1));
    expect(journey.metadata.additionalSpeedRestrictions[0].restrictionFrom, isNull);
    expect(journey.metadata.additionalSpeedRestrictions[0].restrictionUntil, isNull);
  });

  test('Test complex additional speed restrictions are parsed correctly', () async {
    final journey = getJourney('T18');
    final speedRestrictions = journey.data
        .where((it) => it.dataType == .additionalSpeedRestriction)
        .cast<AdditionalSpeedRestrictionData>()
        .toList();

    expect(journey.valid, true);
    expect(speedRestrictions, hasLength(4));

    void checkNormalASRRestriction(AdditionalSpeedRestrictionData data) {
      expect(data.restrictions[0].kmFrom, 64.2);
      expect(data.restrictions[0].kmTo, 26.1);
      expect(data.restrictions[0].orderFrom, 700);
      expect(data.restrictions[0].orderTo, 2100);
      expect(data.restrictions[0].speed, 80);
    }

    // start of normal ASR between Genève-Aéroport and Morges
    expect(speedRestrictions[0].restrictions, hasLength(1));
    checkNormalASRRestriction(speedRestrictions[0]);
    expect(speedRestrictions[0].kmFrom, 64.2);
    expect(speedRestrictions[0].kmTo, 26.1);
    expect(speedRestrictions[0].speed, 80);
    expect(speedRestrictions[0].order, 700);

    // end of normal ASR between Genève-Aéroport and Morges
    expect(speedRestrictions[1].restrictions, hasLength(1));
    checkNormalASRRestriction(speedRestrictions[1]);
    expect(speedRestrictions[1].kmFrom, 64.2);
    expect(speedRestrictions[1].kmTo, 26.1);
    expect(speedRestrictions[1].speed, 80);
    expect(speedRestrictions[1].order, 2100);

    void checkComplexASRRestrictions(AdditionalSpeedRestrictionData data) {
      expect(data.restrictions[0].kmFrom, 83.1);
      expect(data.restrictions[0].kmTo, 6.6);
      expect(data.restrictions[0].orderFrom, 105600);
      expect(data.restrictions[0].orderTo, 210200);
      expect(data.restrictions[0].speed, 50);
      expect(data.restrictions[1].kmFrom, 47.2);
      expect(data.restrictions[1].kmTo, 12.0);
      expect(data.restrictions[1].orderFrom, 206800);
      expect(data.restrictions[1].orderTo, 209100);
      expect(data.restrictions[1].speed, 60);
    }

    // start of complex ASR between Lengnau and Zurich Flughafen
    expect(speedRestrictions[2].restrictions, hasLength(2));
    checkComplexASRRestrictions(speedRestrictions[2]);
    expect(speedRestrictions[2].kmFrom, 83.1);
    expect(speedRestrictions[2].kmTo, 6.6);
    expect(speedRestrictions[2].speed, 50);
    expect(speedRestrictions[2].order, 105600);

    // end of complex ASR between Lengnau and Zurich Flughafen
    expect(speedRestrictions[3].restrictions, hasLength(2));
    checkComplexASRRestrictions(speedRestrictions[3]);
    expect(speedRestrictions[3].kmFrom, 83.1);
    expect(speedRestrictions[3].kmTo, 6.6);
    expect(speedRestrictions[3].speed, 50);
    expect(speedRestrictions[3].order, 210200);

    // metadata should contain all restriction even if multiple are combined
    expect(journey.metadata.additionalSpeedRestrictions, hasLength(3));
    expect(journey.metadata.additionalSpeedRestrictions[0].kmFrom, 64.2);
    expect(journey.metadata.additionalSpeedRestrictions[0].kmTo, 26.1);
    expect(journey.metadata.additionalSpeedRestrictions[0].orderFrom, 700);
    expect(journey.metadata.additionalSpeedRestrictions[0].orderTo, 2100);
    expect(journey.metadata.additionalSpeedRestrictions[0].speed, 80);
    expect(journey.metadata.additionalSpeedRestrictions[1].kmFrom, 47.2);
    expect(journey.metadata.additionalSpeedRestrictions[1].kmTo, 12.0);
    expect(journey.metadata.additionalSpeedRestrictions[1].orderFrom, 206800);
    expect(journey.metadata.additionalSpeedRestrictions[1].orderTo, 209100);
    expect(journey.metadata.additionalSpeedRestrictions[1].speed, 60);
    expect(journey.metadata.additionalSpeedRestrictions[2].kmFrom, 83.1);
    expect(journey.metadata.additionalSpeedRestrictions[2].kmTo, 6.6);
    expect(journey.metadata.additionalSpeedRestrictions[2].orderFrom, 105600);
    expect(journey.metadata.additionalSpeedRestrictions[2].orderTo, 210200);
    expect(journey.metadata.additionalSpeedRestrictions[2].speed, 50);
  });

  test('Test speed change is parsed correctly', () async {
    final journey = TestJourneyRepository.partialJourney('T9999').journey;
    final speedChanges = journey.data.where((it) => it.dataType == .speedChange).cast<SpeedChange>().toList();

    expect(journey.valid, true);
    expect(speedChanges, hasLength(2));
    expect(speedChanges[0].text, 'Zahnstangen Anfang');
    expect(journey.metadata.lineSpeeds[speedChanges[0].order]!, hasLength(2));
    _checkTrainSeriesSpeed<SingleSpeed>(
      journey.metadata.lineSpeeds[speedChanges[0].order]!.elementAt(0),
      expected: '55',
      trainSeries: .R,
      reduced: true,
      brakeSeries: 100,
    );
    _checkTrainSeriesSpeed<SingleSpeed>(
      journey.metadata.lineSpeeds[speedChanges[0].order]!.elementAt(1),
      expected: '50',
      trainSeries: .A,
      reduced: false,
      brakeSeries: 30,
    );
    expect(speedChanges[1].text, 'Zahnstangen Ende');
    expect(journey.metadata.lineSpeeds[speedChanges[1].order]!, hasLength(2));
    _checkTrainSeriesSpeed<SingleSpeed>(
      journey.metadata.lineSpeeds[speedChanges[1].order]!.elementAt(0),
      expected: '80',
      trainSeries: .R,
      reduced: false,
      brakeSeries: 100,
    );
    _checkTrainSeriesSpeed<SingleSpeed>(
      journey.metadata.lineSpeeds[speedChanges[1].order]!.elementAt(1),
      expected: '80',
      trainSeries: .A,
      reduced: false,
      brakeSeries: 30,
    );
  });

  test('Test connection tracks are parsed correctly', () async {
    final journey = TestJourneyRepository.partialJourney('T9999').journey;
    final connectionTracks = journey.data
        .where((it) => it.dataType == .connectionTrack)
        .cast<ConnectionTrack>()
        .toList();

    expect(journey.valid, true);
    expect(connectionTracks, hasLength(3));
    expect(connectionTracks[0].text, isNull);
    expect(journey.metadata.lineSpeeds[connectionTracks[0].order], isNull);
    expect(connectionTracks[1].text, 'AnG. WITZ');
    expect(journey.metadata.lineSpeeds[connectionTracks[1].order], isNull);
    expect(connectionTracks[2].text, '22-6 Uhr');
    expect(journey.metadata.lineSpeeds[connectionTracks[2].order], isNotNull);
    expect(journey.metadata.lineSpeeds[connectionTracks[2].order]!, hasLength(2));
    _checkTrainSeriesSpeed<SingleSpeed>(
      journey.metadata.lineSpeeds[connectionTracks[2].order]!.elementAt(0),
      expected: '45',
      trainSeries: .R,
      reduced: false,
      brakeSeries: null,
    );
    _checkTrainSeriesSpeed<SingleSpeed>(
      journey.metadata.lineSpeeds[connectionTracks[2].order]!.elementAt(1),
      expected: '40',
      trainSeries: .A,
      reduced: false,
      brakeSeries: null,
    );
  });

  test('Test available brake series are parsed correctly', () async {
    var journey = getJourney('T9999');
    expect(journey.valid, true);
    expect(journey.metadata.availableBrakeSeries, hasLength(3));
    expect(journey.metadata.availableBrakeSeries.elementAt(0).trainSeries, TrainSeries.R);
    expect(journey.metadata.availableBrakeSeries.elementAt(0).brakedWeightPercentage, 150);
    expect(journey.metadata.availableBrakeSeries.elementAt(1).trainSeries, TrainSeries.R);
    expect(journey.metadata.availableBrakeSeries.elementAt(1).brakedWeightPercentage, 100);
    expect(journey.metadata.availableBrakeSeries.elementAt(2).trainSeries, TrainSeries.A);
    expect(journey.metadata.availableBrakeSeries.elementAt(2).brakedWeightPercentage, 30);

    journey = getJourney('T5');
    expect(journey.valid, true);
    expect(journey.metadata.availableBrakeSeries, hasLength(17));
    expect(journey.metadata.availableBrakeSeries.elementAt(0).trainSeries, TrainSeries.R);
    expect(journey.metadata.availableBrakeSeries.elementAt(0).brakedWeightPercentage, 105);
    expect(journey.metadata.availableBrakeSeries.elementAt(5).trainSeries, TrainSeries.A);
    expect(journey.metadata.availableBrakeSeries.elementAt(5).brakedWeightPercentage, 50);
    expect(journey.metadata.availableBrakeSeries.elementAt(15).trainSeries, TrainSeries.D);
    expect(journey.metadata.availableBrakeSeries.elementAt(15).brakedWeightPercentage, 30);
    expect(journey.metadata.availableBrakeSeries.elementAt(16).trainSeries, TrainSeries.N);
    expect(journey.metadata.availableBrakeSeries.elementAt(16).brakedWeightPercentage, 30);

    journey = getJourney('T8');
    expect(journey.valid, true);
    expect(journey.metadata.availableBrakeSeries, hasLength(5));
    expect(journey.metadata.availableBrakeSeries.elementAt(0).trainSeries, TrainSeries.R);
    expect(journey.metadata.availableBrakeSeries.elementAt(0).brakedWeightPercentage, 115);
    expect(journey.metadata.availableBrakeSeries.elementAt(1).trainSeries, TrainSeries.R);
    expect(journey.metadata.availableBrakeSeries.elementAt(1).brakedWeightPercentage, 150);
    expect(journey.metadata.availableBrakeSeries.elementAt(2).trainSeries, TrainSeries.N);
    expect(journey.metadata.availableBrakeSeries.elementAt(2).brakedWeightPercentage, 50);
    expect(journey.metadata.availableBrakeSeries.elementAt(3).trainSeries, TrainSeries.R);
    expect(journey.metadata.availableBrakeSeries.elementAt(3).brakedWeightPercentage, 60);
    expect(journey.metadata.availableBrakeSeries.elementAt(4).trainSeries, TrainSeries.A);
    expect(journey.metadata.availableBrakeSeries.elementAt(4).brakedWeightPercentage, 70);
  });

  test('Test available brake series ignores last service point and bracket stations', () async {
    // T58 ends with a bracket station (BRA and BRB). Both should be excluded from available brake series,
    // including their operational point and line speeds.
    var journey = getJourney('T58');
    expect(journey.valid, true);
    expect(journey.metadata.availableBrakeSeries, hasLength(6));
    expect(
      journey.metadata.availableBrakeSeries,
      containsAll([
        const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 150),
        const BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 100),
        const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 125),
        const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 115),
        const BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 80),
        const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 105),
      ]),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.D, brakedWeightPercentage: 60))),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.D, brakedWeightPercentage: 50))),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.D, brakedWeightPercentage: 40))),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.N, brakedWeightPercentage: 80))),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.N, brakedWeightPercentage: 70))),
    );

    // T58-3000 ends at ST2 (not a bracket station). ST2 and subsequent line speeds should be excluded.
    journey = getJourney('T58', relatedTrainInfoEventId: 3000);
    expect(journey.valid, true);
    expect(journey.metadata.availableBrakeSeries, hasLength(3));
    expect(
      journey.metadata.availableBrakeSeries,
      containsAll([
        const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 150),
        const BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 100),
        const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 125),
      ]),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 115))),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 80))),
    );
    expect(
      journey.metadata.availableBrakeSeries,
      isNot(contains(const BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 105))),
    );
  });

  test('Test station/curve speeds are parsed correctly', () async {
    final journey = getJourney('T5');
    expect(journey.valid, true);

    final curvePoints = journey.data.where((it) => it.dataType == .curvePoint).cast<CurvePoint>().toList();
    expect(curvePoints, hasLength(4));
    expect(curvePoints[0].localSpeeds, isNotNull);
    expect(curvePoints[0].localSpeeds, hasLength(4));
    expect(curvePoints[1].localSpeeds, isNotNull);
    expect(curvePoints[1].localSpeeds, hasLength(3));
    expect(curvePoints[2].localSpeeds, isNull);

    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);

    expect(servicePoints, hasLength(3));
    expect(journey.metadata.lineSpeeds[servicePoints[0].order], isNotNull);
    expect(journey.metadata.lineSpeeds[servicePoints[0].order], hasLength(17));
    expect(journey.metadata.lineSpeeds[servicePoints[1].order], isNotNull);
    expect(journey.metadata.lineSpeeds[servicePoints[1].order], hasLength(7));
    expect(journey.metadata.lineSpeeds[servicePoints[2].order], isNotNull);
    expect(journey.metadata.lineSpeeds[servicePoints[2].order], hasLength(17));
  });

  test('Test train characteristics brake series is parsed correctly', () async {
    var journey = getJourney('T5');
    expect(journey.valid, true);
    expect(journey.metadata.brakeSeries, isNotNull);
    expect(journey.metadata.brakeSeries!.trainSeries, TrainSeries.R);
    expect(journey.metadata.brakeSeries!.brakedWeightPercentage, 115);

    journey = getJourney('T59');
    expect(journey.valid, true);
    expect(journey.metadata.brakeSeries, isNotNull);
    expect(journey.metadata.brakeSeries!.trainSeries, TrainSeries.N);
    expect(journey.metadata.brakeSeries!.brakedWeightPercentage, 100);
  });

  test('Test tram area parsed correctly', () async {
    final journey = getJourney('T7');
    expect(journey.valid, true);

    final tramAreas = journey.data.where((it) => it.dataType == .tramArea).cast<TramArea>().toList();
    expect(tramAreas, hasLength(1));
    expect(tramAreas[0].order, 900);
    expect(tramAreas[0].kilometre[0], 37.8);
    expect(tramAreas[0].amountTramSignals, 6);
    expect(tramAreas[0].endKilometre, 36.8);
  });

  test('Test whistle parsed correctly', () async {
    final journey = getJourney('T7');
    expect(journey.valid, true);

    final whistles = journey.data.where((it) => it.dataType == .whistle).cast<Whistle>().toList();
    expect(whistles, hasLength(1));
    expect(whistles[0].order, 610);
    expect(whistles[0].kilometre[0], 39.600);
  });

  test('Test balise parsed correctly', () async {
    final journey = getJourney('T7');
    expect(journey.valid, true);

    final balises = journey.data.where((it) => it.dataType == .balise).cast<Balise>().toList();
    expect(balises, hasLength(8));
    expect(balises[0].order, 600);
    expect(balises[0].kilometre[0], 41.552);
    expect(balises[0].amountLevelCrossings, 1);
    expect(balises[1].order, 601);
    expect(balises[1].kilometre[0], 41.492);
    expect(balises[1].amountLevelCrossings, 1);

    expect(balises[2].order, 604);
    expect(balises[2].amountLevelCrossings, 1);
    expect(balises[3].order, 606);
    expect(balises[3].amountLevelCrossings, 1);
    expect(balises[4].order, 608);
    expect(balises[4].amountLevelCrossings, 1);

    expect(balises[5].order, 611);
    expect(balises[5].amountLevelCrossings, 1);
    expect(balises[6].order, 613);
    expect(balises[6].amountLevelCrossings, 2);
    expect(balises[7].order, 616);
    expect(balises[7].amountLevelCrossings, 1);
  });

  test('Test level crossing parsed correctly', () async {
    final journey = getJourney('T7');
    expect(journey.valid, true);

    final levelCrossings = journey.data.where((it) => it.dataType == .levelCrossing).cast<LevelCrossing>().toList();
    expect(levelCrossings, hasLength(12));
    expect(levelCrossings[0].order, 602);
    expect(levelCrossings[0].kilometre[0], 41.190);
    expect(levelCrossings[1].order, 603);
    expect(levelCrossings[1].kilometre[0], 41.155);
    expect(levelCrossings[2].order, 605);
    expect(levelCrossings[3].order, 607);
    expect(levelCrossings[4].order, 609);
    expect(levelCrossings[5].order, 612);
    expect(levelCrossings[6].order, 614);
    expect(levelCrossings[7].order, 615);
    expect(levelCrossings[8].order, 617);
    expect(levelCrossings[9].order, 1600);
    expect(levelCrossings[10].order, 1601);
    expect(levelCrossings[11].order, 1602);
  });

  test('Test balise-levelCrossing groups are correct', () async {
    final journey = getJourney('T7');
    expect(journey.valid, true);

    final levelCrossingGroups = journey.metadata.levelCrossingGroups;
    expect(levelCrossingGroups, hasLength(9));
    expect(levelCrossingGroups[0], isA<SupervisedLevelCrossingGroup>());
    expect((levelCrossingGroups[0] as SupervisedLevelCrossingGroup).balise.identifier, 'LXA_1');
    expect(levelCrossingGroups[0].levelCrossings, hasLength(1));
    expect(levelCrossingGroups[0].levelCrossings[0].kilometre[0], 41.190);
    expect(levelCrossingGroups[1], isA<SupervisedLevelCrossingGroup>());
    expect((levelCrossingGroups[1] as SupervisedLevelCrossingGroup).balise.identifier, 'LXA_2');
    expect(levelCrossingGroups[1].levelCrossings, hasLength(1));
    expect(levelCrossingGroups[1].levelCrossings[0].kilometre[0], 41.155);
    expect(levelCrossingGroups[6], isA<SupervisedLevelCrossingGroup>());
    expect(levelCrossingGroups[6].levelCrossings, hasLength(2));
    expect(levelCrossingGroups[8], isA<UnsupervisedLevelCrossingGroup>());
    expect(levelCrossingGroups[8].levelCrossings, hasLength(3));
  });

  test('Test station speeds are parsed correctly', () async {
    final journey = getJourney('T8');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);
    expect(servicePoints, hasLength(8));

    // check ServicePoint Bern

    expect(servicePoints[0].localSpeeds, isNotNull);
    final localSpeed0 = servicePoints[0].localSpeeds!;
    expect(localSpeed0, hasLength(4));

    final rSpeedEntry1 = localSpeed0.firstWhereOrNull((speeds) => speeds.trainSeries == .R);
    expect(rSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(rSpeedEntry1!, expected: '75-70-60', trainSeries: TrainSeries.R);

    final oSpeedEntry1 = localSpeed0.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.O);
    expect(oSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(oSpeedEntry1!, expected: '75-70-60', trainSeries: TrainSeries.O);

    final sSpeedEntry1 = localSpeed0.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.S);
    expect(sSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(sSpeedEntry1!, expected: '70-60/50', trainSeries: TrainSeries.S);

    final nSpeedEntry1 = localSpeed0.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.N);
    expect(nSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(nSpeedEntry1!, expected: '70/60', trainSeries: TrainSeries.N);

    // check ServicePoint Wankdorf

    expect(servicePoints[1].localSpeeds, isNull);

    // check ServicePoint Burgdorf

    final localSpeed1 = servicePoints[2].localSpeeds!;
    expect(localSpeed1, hasLength(7));

    final rSpeedEntry2 = localSpeed1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(
      rSpeedEntry2!,
      expected: '75-{70}/[60]',
      trainSeries: TrainSeries.R,
      brakeSeries: 115,
    );

    final oSpeedEntry2 = localSpeed1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.O);
    expect(oSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(oSpeedEntry2!, expected: '75-{70}/[60]', trainSeries: TrainSeries.O);

    final aSpeedEntry2 = localSpeed1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.A);
    expect(aSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(aSpeedEntry2!, expected: '70', trainSeries: TrainSeries.A);

    final dSpeedEntry2 = localSpeed1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.D);
    expect(dSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(dSpeedEntry2!, expected: '70', trainSeries: TrainSeries.D);

    final nSpeedEntry2 = localSpeed1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.N);
    expect(nSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(nSpeedEntry2!, expected: '75-{XX}/[XX]', trainSeries: TrainSeries.N);

    // check ServicePoint Olten

    final localSpeed3 = servicePoints[3].localSpeeds!;
    expect(localSpeed3, hasLength(2));

    final nSpeedEntry3 = localSpeed3.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.N);
    expect(nSpeedEntry3, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(nSpeedEntry3!, expected: '80/70-60', trainSeries: TrainSeries.N);

    final sSpeedEntry3 = localSpeed3.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.S);
    expect(sSpeedEntry3, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(sSpeedEntry3!, expected: '70-60/50', trainSeries: TrainSeries.S);

    // check ServicePoint Dulliken

    final localSpeed4 = servicePoints[4].localSpeeds!;
    expect(localSpeed4, hasLength(2));

    final rSpeedEntry4 = localSpeed4.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry4, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(rSpeedEntry4!, expected: '75-70-65', trainSeries: TrainSeries.R);

    final aSpeedEntry4 = localSpeed4.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.A);
    expect(aSpeedEntry4, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(aSpeedEntry4!, expected: '70', trainSeries: TrainSeries.A);

    // check ServicePoint Aarau

    final localSpeed5 = servicePoints[5].localSpeeds;
    expect(localSpeed5, isNull);

    // check ServicePoint Lenzburg

    final localSpeed6 = servicePoints[6].localSpeeds!;
    expect(localSpeed6, hasLength(2));

    final rSpeedEntry6 = localSpeed6.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry6, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(rSpeedEntry6!, expected: '70-65/55', trainSeries: TrainSeries.R);

    final aSpeedEntry6 = localSpeed6.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.A);
    expect(aSpeedEntry6, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(aSpeedEntry6!, expected: '75', trainSeries: TrainSeries.A);

    // check ServicePoint Zuerich

    final localSpeed7 = servicePoints[7].localSpeeds!;
    expect(localSpeed7, hasLength(2));

    final rSpeedEntry7 = localSpeed7.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry7, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(rSpeedEntry7!, expected: '60', trainSeries: TrainSeries.R);

    final aSpeedEntry7 = localSpeed7.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.A);
    expect(aSpeedEntry7, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(aSpeedEntry7!, expected: '60', trainSeries: TrainSeries.A);
  });

  test('Test graduated station speeds are parsed correctly', () async {
    final journey = getJourney('T8');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);
    expect(servicePoints, hasLength(8));

    // check ServicePoint Bern

    expect(servicePoints[0].graduatedSpeedInfo, isNotNull);
    final graduatedStationSpeeds1 = servicePoints[0].graduatedSpeedInfo!;
    expect(graduatedStationSpeeds1, hasLength(4));

    final rSpeedEntry1 = graduatedStationSpeeds1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(
      rSpeedEntry1!,
      expected: '75-70-60',
      trainSeries: TrainSeries.R,
      text: 'Zusatzinformation A',
    );

    final oSpeedEntry1 = graduatedStationSpeeds1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.O);
    expect(oSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(
      oSpeedEntry1!,
      expected: '75-70-60',
      trainSeries: TrainSeries.O,
      text: 'Zusatzinformation A',
    );

    final sSpeedEntry1 = graduatedStationSpeeds1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.S);
    expect(sSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(
      sSpeedEntry1!,
      expected: '70-60/50',
      trainSeries: TrainSeries.S,
      text: 'Zusatzinformation A',
    );

    final nSpeedEntry1 = graduatedStationSpeeds1.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.N);
    expect(nSpeedEntry1, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(
      nSpeedEntry1!,
      expected: '70/60',
      trainSeries: TrainSeries.N,
      text: 'Zusatzinformation B',
    );

    final relevantSpeedInfo = servicePoints[0].relevantGraduatedSpeedInfo(
      BrakeSeries(trainSeries: TrainSeries.N, brakedWeightPercentage: 50),
    );
    expect(relevantSpeedInfo, hasLength(1));
    expect(relevantSpeedInfo[0].text, 'Zusatzinformation B');
    expect(relevantSpeedInfo[0].trainSeries, TrainSeries.N);

    // check ServicePoint Wankdorf

    expect(servicePoints[1].graduatedSpeedInfo, isNull);

    // check ServicePoint Burgdorf

    final graduatedStationSpeeds2 = servicePoints[2].graduatedSpeedInfo!;
    expect(graduatedStationSpeeds2, hasLength(3));

    final rSpeedEntry2 = graduatedStationSpeeds2.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry2, isNull);

    final oSpeedEntry2 = graduatedStationSpeeds2.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.O);
    expect(oSpeedEntry2, isNull);

    final aSpeedEntry2 = graduatedStationSpeeds2.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.A);
    expect(aSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(
      aSpeedEntry2!,
      expected: '70',
      trainSeries: TrainSeries.A,
      text: 'Zusatzinformation B',
    );

    final dSpeedEntry2 = graduatedStationSpeeds2.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.D);
    expect(dSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<SingleSpeed>(
      dSpeedEntry2!,
      expected: '70',
      trainSeries: TrainSeries.D,
      text: 'Zusatzinformation B',
    );

    final nSpeedEntry2 = graduatedStationSpeeds2.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.N);
    expect(nSpeedEntry2, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(
      nSpeedEntry2!,
      expected: '75-{XX}/[XX]',
      trainSeries: TrainSeries.N,
      text: 'Zusatzinformation C',
    );

    // check ServicePoint Olten

    final graduatedStationSpeeds3 = servicePoints[3].graduatedSpeedInfo!;
    expect(graduatedStationSpeeds3, hasLength(2));

    final nSpeedEntry3 = graduatedStationSpeeds3.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.N);
    expect(nSpeedEntry3, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(
      nSpeedEntry3!,
      expected: '80/70-60',
      trainSeries: TrainSeries.N,
      text: 'Zusatzinformation A',
    );

    final sSpeedEntry3 = graduatedStationSpeeds3.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.S);
    expect(sSpeedEntry3, isNotNull);
    _checkTrainSeriesSpeed<IncomingOutgoingSpeed>(
      sSpeedEntry3!,
      expected: '70-60/50',
      trainSeries: TrainSeries.S,
      text: 'Zusatzinformation A',
    );

    // check ServicePoint Dulliken

    final graduatedStationSpeeds4 = servicePoints[4].graduatedSpeedInfo!;
    expect(graduatedStationSpeeds4, hasLength(2));

    final rSpeedEntry4 = graduatedStationSpeeds4.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry4, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(
      rSpeedEntry4!,
      expected: '75-70-65',
      trainSeries: TrainSeries.R,
      text: 'Zusatzinformation D',
    );

    final oSpeedEntry4 = graduatedStationSpeeds4.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.O);
    expect(oSpeedEntry4, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(
      oSpeedEntry4!,
      expected: '75-70-65',
      trainSeries: TrainSeries.O,
      text: 'Zusatzinformation D',
    );

    // check ServicePoint Aarau

    final graduatedStationSpeeds5 = servicePoints[5].graduatedSpeedInfo!;
    expect(graduatedStationSpeeds5, hasLength(2));

    final rSpeedEntry5 = graduatedStationSpeeds5.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.R);
    expect(rSpeedEntry5, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(
      rSpeedEntry5!,
      expected: '75-70-65',
      trainSeries: TrainSeries.R,
      text: 'Gleis 4: Ausfahrt Richtung Lenzburg',
    );

    final oSpeedEntry5 = graduatedStationSpeeds5.firstWhereOrNull((speeds) => speeds.trainSeries == TrainSeries.O);
    expect(oSpeedEntry5, isNotNull);
    _checkTrainSeriesSpeed<GraduatedSpeed>(
      oSpeedEntry5!,
      expected: '75-70-65',
      trainSeries: TrainSeries.O,
      text: 'Gleis 4: Ausfahrt Richtung Lenzburg',
    );
  });

  test('Test calculatedSpeed are parsed correctly for each service point', () async {
    final journey = getJourney('T23');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(16));

    // service points without calculated speed
    final servicePointIdxWithoutCalculatedSpeed = {0, 1, 12, 13, 15};
    expect(
      servicePoints
          .whereIndexed((idx, _) => servicePointIdxWithoutCalculatedSpeed.contains(idx))
          .every(
            (sP) => journey.metadata.calculatedSpeeds[sP.order] == null,
          ),
      isTrue,
    );

    final servicePointIdxWithNullSpeed = {0, 12, 13, 15};
    expect(
      servicePoints
          .whereIndexed((idx, _) => servicePointIdxWithNullSpeed.contains(idx))
          .every(
            (sP) =>
                journey.metadata.calculatedSpeeds.containsKey(sP.order) &&
                journey.metadata.calculatedSpeeds[sP.order] == null,
          ),
      isTrue,
    );

    // service points with calculated speed
    expect(journey.metadata.calculatedSpeeds[servicePoints[2].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[2].order], equals(Speed.parse('110')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[3].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[3].order], equals(Speed.parse('135')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[4].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[4].order], equals(Speed.parse('0')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[5].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[5].order], equals(Speed.parse('130')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[6].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[6].order], equals(Speed.parse('0')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[7].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[7].order], equals(Speed.parse('90')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[9].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[9].order], equals(Speed.parse('130')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[11].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[11].order], equals(Speed.parse('80')));
    expect(journey.metadata.calculatedSpeeds[servicePoints[14].order], isNotNull);
    expect(journey.metadata.calculatedSpeeds[servicePoints[14].order], equals(Speed.parse('0')));
  });

  test('Test advised speeds are parsed correctly', () async {
    final journey = getJourney('T24');
    expect(journey.valid, true);

    final advisedSpeeds = journey.metadata.advisedSpeedSegments.toList();
    expect(advisedSpeeds.length, 5);

    expect(advisedSpeeds[0], isA<FollowTrainAdvisedSpeedSegment>());
    expect(advisedSpeeds[0].speed, equals(SingleSpeed(value: '80')));
    expect(advisedSpeeds[0].isDIST, isFalse);
    expect(advisedSpeeds[0].startOrder, 500);
    expect(advisedSpeeds[0].endOrder, 2500);
    expect(advisedSpeeds[0].endData, equals(journey.data[7]));
    expect(advisedSpeeds[0].isEndDataCalculated, isFalse);
    expect(advisedSpeeds[0].additionalHints, hasLength(1));
    expect(advisedSpeeds[0].additionalHints, <AdvisedSpeedSegmentHint>{.servicePointWithLocalSpeed});

    expect(advisedSpeeds[1], isA<FollowTrainAdvisedSpeedSegment>());
    expect(advisedSpeeds[1].speed, equals(SingleSpeed(value: '0')));
    expect(advisedSpeeds[1].isDIST, isTrue);
    expect(advisedSpeeds[1].startOrder, 101500);
    expect(advisedSpeeds[1].endOrder, 201500);
    expect(advisedSpeeds[1].endData, equals(journey.data[23]));
    expect(advisedSpeeds[1].isEndDataCalculated, isFalse);
    expect(advisedSpeeds[1].additionalHints, hasLength(2));
    expect(advisedSpeeds[1].additionalHints, <AdvisedSpeedSegmentHint>{
      .servicePointWithLocalSpeed,
      .curvePointWithLocalSpeed,
    });

    expect(advisedSpeeds[2], isA<TrainFollowingAdvisedSpeedSegment>());
    expect(advisedSpeeds[2].speed, equals(SingleSpeed(value: '120')));
    expect(advisedSpeeds[2].isDIST, isFalse);
    expect(advisedSpeeds[2].startOrder, 301050);
    expect(advisedSpeeds[2].endOrder, 304950);
    expect(advisedSpeeds[2].endData, equals(journey.data[32]));
    expect(advisedSpeeds[2].isEndDataCalculated, isTrue);
    expect(advisedSpeeds[2].additionalHints, hasLength(0));

    expect(advisedSpeeds[3], isA<VelocityMaxAdvisedSpeedSegment>());
    expect(advisedSpeeds[3].speed, isNull);
    expect(advisedSpeeds[3].isDIST, isFalse);
    expect(advisedSpeeds[3].startOrder, 305100);
    expect(advisedSpeeds[3].endOrder, 500500);
    expect(advisedSpeeds[3].endData, equals(journey.data[46]));
    expect(advisedSpeeds[3].isEndDataCalculated, isFalse);
    expect(advisedSpeeds[3].additionalHints, hasLength(3));
    expect(advisedSpeeds[3].additionalHints, <AdvisedSpeedSegmentHint>{
      .servicePointWithLocalSpeed,
      .curvePointWithLocalSpeed,
      .additionalSpeedRestriction,
    });

    expect(advisedSpeeds[4], isA<FixedTimeAdvisedSpeedSegment>());
    expect(advisedSpeeds[4].speed, SingleSpeed(value: '80'));
    expect(advisedSpeeds[4].startOrder, 500500);
    expect(advisedSpeeds[4].endOrder, 500950);
    expect(advisedSpeeds[4].endData, equals(journey.data[48]));
    expect(advisedSpeeds[4].isEndDataCalculated, isFalse);
    expect(advisedSpeeds[4].additionalHints, hasLength(0));
  });

  test('Test signaled position is null when nothing is given', () async {
    final journey = getJourney('T9');
    expect(journey.valid, true);
    expect(journey.metadata.signaledPosition, isNull);
  });

  test('Test signaled position has correct order', () async {
    final journey = getJourney('T9', relatedTrainInfoEventId: 1000);
    expect(journey.valid, true);
    expect(journey.metadata.signaledPosition, isNotNull);
    expect(journey.metadata.signaledPosition?.order, equals(3000));
  });

  test('Test CommunicationNetworks parsed correctly', () async {
    final journey = getJourney('T24');
    expect(journey.valid, isTrue);

    final networkChanges = journey.metadata.communicationNetworkChanges;
    expect(networkChanges, hasLength(6));

    expect(networkChanges[0].order, 0);
    expect(networkChanges[0].communicationNetworkType, CommunicationNetworkType.gsmP);
    expect(networkChanges[0].isServicePoint, true);

    expect(networkChanges[1].order, 100900);
    expect(networkChanges[1].communicationNetworkType, CommunicationNetworkType.gsmP);
    expect(networkChanges[1].isServicePoint, false);

    expect(networkChanges[2].order, 200900);
    expect(networkChanges[2].communicationNetworkType, CommunicationNetworkType.gsmP);
    expect(networkChanges[2].isServicePoint, false);

    expect(networkChanges[3].order, 300450);
    expect(networkChanges[3].communicationNetworkType, CommunicationNetworkType.gsmP);
    expect(networkChanges[3].isServicePoint, false);

    expect(networkChanges[4].order, 400550);
    expect(networkChanges[4].communicationNetworkType, CommunicationNetworkType.gsmP);
    expect(networkChanges[4].isServicePoint, false);

    expect(networkChanges[5].order, 500450);
    expect(networkChanges[5].communicationNetworkType, CommunicationNetworkType.gsmP);
    expect(networkChanges[5].isServicePoint, false);
  });

  test('Test opFootNote parsed correctly', () async {
    final journey = getJourney('T15');
    expect(journey.valid, true);

    final opFootNotes = journey.data.whereType<OpFootNote>().toList();
    expect(opFootNotes, hasLength(3));
    expect(opFootNotes[0].footNote.type, FootNoteType.decisiveGradientDown);
    expect(opFootNotes[0].footNote.text, 'Renens - Lausanne <i>"via saut-de-mouton"</i> 0‰');
    expect(opFootNotes[0].footNote.refText, '1)');
    expect(opFootNotes[1].footNote.type, FootNoteType.contact);
    expect(
      opFootNotes[1].footNote.text,
      'Das ist <b>fett <i>und kursiv</i></b> <br/>und das ist <br/><i>noch kursiv</i>.',
    );
    expect(opFootNotes[1].footNote.refText, '1)');
    expect(opFootNotes[2].footNote.type, FootNoteType.contact);
    expect(opFootNotes[2].footNote.text, '+41 512 800 506 RBC Lavaux');
    expect(opFootNotes[2].footNote.refText, '1)');
  });

  test('Test lineFootNote parsed correctly', () async {
    final journey = getJourney('T15');
    expect(journey.valid, true);

    final lineFootNotes = journey.data.whereType<LineFootNote>().toList();
    expect(lineFootNotes, hasLength(3));
    expect(lineFootNotes[0].footNote.type, isNull);
    expect(lineFootNotes[0].footNote.identifier, '072869607d536b607a61111cf910784a');
    expect(lineFootNotes[0].footNote.text, 'admis seulement pour <b>RABe 503, ETR 610</b>');
    expect(lineFootNotes[0].footNote.trainSeries, [TrainSeries.N]);
    expect(lineFootNotes[0].locationName, 'Lausanne');
    expect(lineFootNotes[1].footNote.type, isNull);
    expect(lineFootNotes[1].footNote.identifier, '072869607d536b607a61111cf910784a');
    expect(lineFootNotes[1].footNote.text, 'admis seulement pour <b>RABe 503, ETR 610</b>');
    expect(lineFootNotes[1].footNote.trainSeries, [TrainSeries.N]);
    expect(lineFootNotes[1].locationName, 'Pully');
    expect(lineFootNotes[2].footNote.type, isNull);
    expect(lineFootNotes[2].footNote.identifier, '072869607d536b607a61111cf910784a');
    expect(lineFootNotes[2].footNote.text, 'admis seulement pour <b>RABe 503, ETR 610</b>');
    expect(lineFootNotes[2].footNote.trainSeries, [TrainSeries.N]);
    expect(lineFootNotes[2].locationName, 'Taillepied');

    expect(journey.metadata.lineFootNoteLocations, hasLength(1));
    expect(journey.metadata.lineFootNoteLocations['072869607d536b607a61111cf910784a'], hasLength(3));
    expect(journey.metadata.lineFootNoteLocations['072869607d536b607a61111cf910784a']![0], 'Lausanne');
    expect(journey.metadata.lineFootNoteLocations['072869607d536b607a61111cf910784a']![1], 'Pully');
    expect(journey.metadata.lineFootNoteLocations['072869607d536b607a61111cf910784a']![2], 'Taillepied');
  });

  test('Test trackFootNote parsed correctly', () async {
    final journey = getJourney('T15');
    expect(journey.valid, true);

    final trackFootNotes = journey.data.whereType<TrackFootNote>().toList();
    expect(trackFootNotes, hasLength(1));
    expect(trackFootNotes[0].footNote.type, FootNoteType.journey);
    expect(trackFootNotes[0].footNote.text, 'TrackFootNote nur für R');
    expect(trackFootNotes[0].footNote.trainSeries, hasLength(1));
    expect(trackFootNotes[0].footNote.trainSeries[0], TrainSeries.R);
    expect(trackFootNotes[0].footNote.refText, '1)');
  });

  test('Test operational indications parsed correctly', () async {
    final journey = getJourney('T22');
    expect(journey.valid, true);

    final operationalIndications = journey.data.whereType<OperationalIndication>().toList();
    expect(operationalIndications, hasLength(3));

    expect(operationalIndications[0].order, 0);
    expect(operationalIndications[0].texts, hasLength(1));
    expect(operationalIndications[0].texts[0], 'Renens VD: Halt an Halteort 3');
    expect(operationalIndications[1].order, 100000);
    expect(operationalIndications[1].texts, hasLength(2));
    expect(operationalIndications[1].texts, contains('Lausanne: Halt an Halteort 2'));
    expect(
      operationalIndications[1].texts,
      contains(
        'Strecke INN - MR: Bahnübergangsanlagen ohne Balisenüberwachung<br/>Straba. = Strassenbahnbereich<br/>E Straba. = Ende Strassenbahnbanbereich<br/>K Ende = Kurvenende<br/>F Fake = FakingIt',
      ),
    );
    expect(operationalIndications[2].order, 200000);
    expect(operationalIndications[2].texts, hasLength(1));
    expect(
      operationalIndications[2].texts[0],
      contains(
        'Pully: Vorziehen bis Ende Perron. Das ist ein sehr langer einzeiliger Text um zu prüfen, ob die Anzeige korrekt damit umgehen kann.',
      ),
    );
  });

  test('Test ContactList T9999 parsed correctly', () async {
    final journey = getJourney('T9999');
    expect(journey.valid, true);

    final radioContactLists = journey.metadata.radioContactLists.toList();

    expect(radioContactLists.length, 5);
    expect(radioContactLists[0].mainContacts.length, 1);
    expect(radioContactLists[0].mainContacts.first.contactIdentifier, '1304');
    expect(radioContactLists[1].mainContacts.length, 1);
    expect(radioContactLists[1].mainContacts.first.contactIdentifier, '(1305)');
    expect(radioContactLists[2].mainContacts.length, 1);
    expect(radioContactLists[2].selectiveContacts.length, 3);
    expect(radioContactLists[2].selectiveContacts.first.contactIdentifier, '1302');
    expect(radioContactLists[2].selectiveContacts.first.contactRole, 'Richtung Süd: Fahrdienstleiter');
    expect(radioContactLists[3].mainContacts.first.contactIdentifier, '1304');
    expect(radioContactLists[4].mainContacts.first.contactIdentifier, '(1305)');
  });

  test('Test ContactList T12 parsed correctly', () async {
    final journey = getJourney('T12');
    expect(journey.valid, true);

    final radioContactLists = journey.metadata.radioContactLists.toList();

    expect(radioContactLists.length, 6);
    expect(radioContactLists[0].mainContacts.length, 1);
    expect(radioContactLists[0].mainContacts.first.contactIdentifier, '1407');
    expect(radioContactLists[1].mainContacts.length, 3);
    expect(radioContactLists[1].mainContacts.first.contactIdentifier, '1608');
    expect(radioContactLists[2].mainContacts.length, 1);
    expect(radioContactLists[2].selectiveContacts.length, 3);
    expect(radioContactLists[2].selectiveContacts.first.contactIdentifier, '1103');
    expect(radioContactLists[2].selectiveContacts.first.contactRole, 'Richtung Süd: Fahrdienstleiter');
    expect(radioContactLists[3].mainContacts.length, 1);
    expect(radioContactLists[3].mainContacts.first.contactIdentifier, '1407');
    expect(radioContactLists[4].mainContacts.length, 1);
    expect(radioContactLists[4].selectiveContacts.length, 3);
    expect(radioContactLists[4].selectiveContacts.first.contactIdentifier, '1103');
    expect(radioContactLists[4].selectiveContacts.first.contactRole, 'Richtung Süd: Fahrdienstleiter');
    expect(radioContactLists[5].mainContacts.length, 1);
    expect(radioContactLists[5].mainContacts.first.contactIdentifier, '1407');

    // sim corridor gets mapped to a track foot note
    final trackFootNotes = journey.data.whereType<TrackFootNote>().toList();
    expect(trackFootNotes, hasLength(4));
    expect(trackFootNotes.every((it) => it.footNote.refText == 'SIM' && it.footNote.type == .contact), isTrue);
    expect(trackFootNotes[0].footNote.text, isEmpty);
    expect(trackFootNotes[1].footNote.text, isNotEmpty);
    expect(trackFootNotes[2].footNote.text, isEmpty);
    expect(trackFootNotes[3].footNote.text, isNotEmpty);
  });

  test('Test SIM ContactList T20 parsed correctly', () async {
    final journey = getJourney('T20');
    expect(journey.valid, true);

    final radioContactLists = journey.metadata.radioContactLists.toList();

    expect(radioContactLists.length, 6);
    expect(radioContactLists[0].mainContacts.length, 1);
    expect(radioContactLists[0].mainContacts.first.contactIdentifier, '1305');
    expect(radioContactLists[0].isSimCorridor, false);
    expect(radioContactLists[1].isSimCorridor, false);
    expect(radioContactLists[2].isSimCorridor, false);
    expect(radioContactLists[3].isSimCorridor, false);
    expect(radioContactLists[4].isSimCorridor, false);
    expect(radioContactLists[5].isSimCorridor, false);
  });

  test('Test DecisiveGradientArea parsed correctly', () {
    final journey = getJourney('T15');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();

    expect(servicePoints, hasLength(4));
    expect(servicePoints[0].decisiveGradient, isNotNull);
    expect(servicePoints[0].decisiveGradient!.uphill, isNull);
    expect(servicePoints[0].decisiveGradient!.downhill, 10.0);
    expect(servicePoints[1].decisiveGradient, isNull);
    expect(servicePoints[2].decisiveGradient, isNotNull);
    expect(servicePoints[2].decisiveGradient!.uphill, 11.0);
    expect(servicePoints[2].decisiveGradient!.downhill, isNull);
    expect(servicePoints[3].decisiveGradient, isNotNull);
    expect(servicePoints[3].decisiveGradient!.uphill, 3.0);
    expect(servicePoints[3].decisiveGradient!.downhill, 8.0);
  });

  test('Test ArrivalDepartureTime parsed correctly in near time', () {
    final journey = getJourney('T16');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(8));

    // has calculated times
    expect(journey.metadata.anyOperationalArrivalDepartureTimes, isTrue);

    // ambiguousDepartureTime and plannedOperationalDepartureTime
    final genevaAirport = servicePoints[0];
    expect(genevaAirport.arrivalDepartureTime, isNotNull);
    expect(genevaAirport.arrivalDepartureTime!.operationalDepartureTime, DateTime.parse('2025-05-12T16:14:25Z'));
    expect(genevaAirport.arrivalDepartureTime!.plannedDepartureTime, DateTime.parse('2025-05-12T15:13:40Z'));
    expect(genevaAirport.arrivalDepartureTime!.hasAnyOperationalTime, isTrue);
    // single ambiguousDepartureTime ('time not calculated')
    final geneva = servicePoints[1];
    expect(geneva.arrivalDepartureTime, isNotNull);
    expect(geneva.arrivalDepartureTime!.operationalDepartureTime, isNull);
    expect(geneva.arrivalDepartureTime!.plannedDepartureTime, DateTime.parse('2025-05-12T15:24:25Z'));
    expect(geneva.arrivalDepartureTime!.hasAnyOperationalTime, isFalse);
    // ambiguousDepartureTime and plannedOperationalDepartureTime
    final nyon = servicePoints[2];
    expect(nyon.arrivalDepartureTime, isNotNull);
    expect(nyon.arrivalDepartureTime!.operationalDepartureTime, DateTime.parse('2025-05-12T16:39:59Z'));
    expect(nyon.arrivalDepartureTime!.plannedDepartureTime, DateTime.parse('2025-05-12T15:39:43Z'));
    expect(nyon.arrivalDepartureTime!.hasAnyOperationalTime, isTrue);
    // single ambiguousArrivalTime
    final morges = servicePoints[3];
    expect(morges.arrivalDepartureTime, isNotNull);
    expect(morges.arrivalDepartureTime!.operationalDepartureTime, isNull);
    expect(morges.arrivalDepartureTime!.plannedDepartureTime, isNull);
    expect(morges.arrivalDepartureTime!.operationalArrivalTime, isNull);
    expect(morges.arrivalDepartureTime!.plannedArrivalTime, DateTime.parse('2025-05-12T15:55:23Z'));
    // ambiguousArrivalTime and plannedArrivalTime
    final lausanne = servicePoints[4];
    expect(lausanne.arrivalDepartureTime, isNotNull);
    expect(lausanne.arrivalDepartureTime!.operationalDepartureTime, isNull);
    expect(lausanne.arrivalDepartureTime!.plannedDepartureTime, isNull);
    expect(lausanne.arrivalDepartureTime!.operationalArrivalTime, DateTime.parse('2025-05-12T17:07:12Z'));
    expect(lausanne.arrivalDepartureTime!.plannedArrivalTime, DateTime.parse('2025-05-12T16:07:20Z'));
    expect(lausanne.arrivalDepartureTime!.hasAnyOperationalTime, isTrue);
    // ambiguousArrivalTime, plannedArrivalTime and ambiguousDepartureTime
    final vevey = servicePoints[5];
    expect(vevey.arrivalDepartureTime, isNotNull);
    expect(vevey.arrivalDepartureTime!.operationalDepartureTime, isNull);
    expect(vevey.arrivalDepartureTime!.plannedDepartureTime, DateTime.parse('2025-05-12T16:29:12Z'));
    expect(vevey.arrivalDepartureTime!.operationalArrivalTime, DateTime.parse('2025-05-12T17:28:56Z'));
    expect(vevey.arrivalDepartureTime!.plannedArrivalTime, DateTime.parse('2025-05-12T16:28:12Z'));
    expect(vevey.arrivalDepartureTime!.hasAnyOperationalTime, isTrue);
    expect(vevey.arrivalDepartureTime!.plannedReleasedTime, DateTime.parse('2025-05-12T16:29:00Z'));
    // all times
    final montreux = servicePoints[6];
    expect(montreux.arrivalDepartureTime, isNotNull);
    expect(montreux.arrivalDepartureTime!.operationalDepartureTime, DateTime.parse('2025-05-12T17:36:42Z'));
    expect(montreux.arrivalDepartureTime!.plannedDepartureTime, DateTime.parse('2025-05-12T16:36:12Z'));
    expect(montreux.arrivalDepartureTime!.operationalArrivalTime, DateTime.parse('2025-05-12T17:35:16Z'));
    expect(montreux.arrivalDepartureTime!.plannedArrivalTime, DateTime.parse('2025-05-12T16:35:12Z'));
    expect(montreux.arrivalDepartureTime!.hasAnyOperationalTime, isTrue);
    // none again
    final aigle = servicePoints[7];
    expect(aigle.arrivalDepartureTime, isNull);
  });

  test('metadata.hasCalculatedTimes_whenNoCalculatedTimesInJourney_thenFalse', () {
    final journey = getJourney('T4');
    expect(journey.valid, true);

    // has calculated times
    expect(journey.metadata.anyOperationalArrivalDepartureTimes, isFalse);
  });

  test('metadata.hasCalculatedTimes_whenNoTimesInJourney_thenFalse', () {
    final journey = getJourney('T5');
    expect(journey.valid, true);

    // has calculated times
    expect(journey.metadata.anyOperationalArrivalDepartureTimes, isFalse);
  });

  test('Test stations signs are parsed correctly', () {
    final journey = getJourney('T21');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();

    expect(servicePoints, hasLength(8));
    expect(servicePoints[0].stationSign1, StationSign.noExitSignal);
    expect(servicePoints[0].stationSign2, isNull);
    expect(servicePoints[1].stationSign1, StationSign.noEntrySignal);
    expect(servicePoints[1].stationSign2, StationSign.entryStationWithoutRailFreeAccess);
    expect(servicePoints[2].stationSign1, StationSign.deadendStation);
    expect(servicePoints[2].stationSign2, StationSign.noEntryExitSignal);
    expect(servicePoints[3].stationSign1, StationSign.openLevelCrossingBeforeExitSignal);
    expect(servicePoints[3].stationSign2, isNull);
    expect(servicePoints[4].stationSign1, StationSign.openLevelCrossingBeforeExitSignal);
    expect(servicePoints[4].stationSign2, isNull);
    expect(servicePoints[5].stationSign1, isNull);
    expect(servicePoints[5].stationSign2, isNull);
    expect(servicePoints[6].stationSign1, isNull);
    expect(servicePoints[6].stationSign2, isNull);
    expect(servicePoints[7].stationSign1, isNull);
    expect(servicePoints[7].stationSign2, isNull);
  });

  test('whenTafTapLocationHasNSPWithTrackGroup_thenServicePointHasNonNullTrackGroup', () {
    final journey = getJourney('T6');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);
    expect(servicePoints[0].trackGroup, isNull);
    expect(servicePoints[1].name, equals('Hardbrücke'));
    expect(servicePoints[1].trackGroup, equals('3'));
    expect(servicePoints[6].trackGroup, equals('N'));
  });

  test('Test stations properties are parsed correctly', () {
    final journey = getJourney('T21');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();

    // Geneve-Aeroport
    expect(servicePoints, hasLength(8));
    expect(servicePoints[0].properties, hasLength(1));
    expect(servicePoints[0].properties[0].sign, StationSign.deadendStation);
    expect(servicePoints[0].properties[0].text, '<b>A');
    expect(servicePoints[0].properties[0].speeds, hasLength(1));
    expect(servicePoints[0].properties[0].speeds![0].speed, isA<SingleSpeed>());
    expect((servicePoints[0].properties[0].speeds![0].speed as SingleSpeed).value, '55');
    expect((servicePoints[0].properties[0].speeds![0].speed as SingleSpeed).isSquared, true);
    expect((servicePoints[0].properties[0].speeds![0].speed as SingleSpeed).isCircled, false);

    // Nyon
    expect(servicePoints[2].properties, hasLength(1));
    expect(servicePoints[2].properties[0].sign, isNull);
    expect(servicePoints[2].properties[0].text, isNull);
    expect(servicePoints[2].properties[0].speeds, hasLength(17));
    final speed = servicePoints[2].properties[0].speeds.speedFor(TrainSeries.A, brakedWeightPercentage: 50)!.speed;
    expect(speed, isA<IncomingOutgoingSpeed>());
    final incomingOutgoingSpeed = speed as IncomingOutgoingSpeed;
    expect((incomingOutgoingSpeed.incoming as SingleSpeed).value, '60');
    expect((incomingOutgoingSpeed.incoming as SingleSpeed).isSquared, true);
    expect((incomingOutgoingSpeed.incoming as SingleSpeed).isCircled, false);
    expect((incomingOutgoingSpeed.outgoing as SingleSpeed).value, '70');
    expect((incomingOutgoingSpeed.outgoing as SingleSpeed).isCircled, true);
    expect((incomingOutgoingSpeed.outgoing as SingleSpeed).isSquared, false);

    // Vevey
    expect(servicePoints[5].properties, hasLength(3));
    expect(servicePoints[5].properties[0].sign, isNull);
    expect(servicePoints[5].properties[0].text, '<i>via Stammlinie');
    expect(servicePoints[5].properties[0].speeds, isNull);
    expect(servicePoints[5].properties[1].sign, isNull);
    expect(servicePoints[5].properties[1].text, isNull);
    expect(servicePoints[5].properties[1].speeds, isNotNull);
    expect(servicePoints[5].properties[1].speeds![0].reduced, true);
    expect(servicePoints[5].properties[1].speeds![0].speed, isA<SingleSpeed>());
    expect((servicePoints[5].properties[1].speeds![0].speed as SingleSpeed).value, '35');
    expect((servicePoints[5].properties[1].speeds![0].speed as SingleSpeed).isSquared, false);
    expect((servicePoints[5].properties[1].speeds![0].speed as SingleSpeed).isCircled, false);
    expect(servicePoints[5].properties[2].sign, StationSign.deadendStation);
    expect(servicePoints[5].properties[2].text, '<b>A');
    expect(servicePoints[5].properties[2].speeds, isNull);

    // Aigle
    expect(servicePoints[7].properties, hasLength(1));
    expect(servicePoints[7].properties[0].sign, StationSign.entryOccupiedTrack);
    expect(servicePoints[7].properties[0].text, isNull);
    expect(servicePoints[7].properties[0].speeds, isNull);
  });

  test('Test properties for brake series', () {
    final journey = getJourney('T21');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();

    // Geneve-Aeroport
    expect(
      servicePoints[0].propertiesFor(BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 50)),
      hasLength(1),
    );
    expect(
      servicePoints[0].propertiesFor(BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 60)),
      hasLength(0),
    );
    expect(
      servicePoints[0].propertiesFor(BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 115)),
      hasLength(0),
    );

    // Vevey
    expect(
      servicePoints[5].propertiesFor(BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 50)),
      hasLength(3),
    );
    expect(
      servicePoints[5].propertiesFor(BrakeSeries(trainSeries: TrainSeries.A, brakedWeightPercentage: 60)),
      hasLength(3),
    );
    expect(
      servicePoints[5].propertiesFor(BrakeSeries(trainSeries: TrainSeries.R, brakedWeightPercentage: 115)),
      hasLength(2),
    );
  });

  test('Test local regulations are parsed correctly', () {
    final journey = getJourney('T26');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(3));

    // Genève-Aéroport
    final geneveAirport = servicePoints[0];
    final geneveAirportSegmentsIds = geneveAirport.localRegulationSegmentIds;
    expect(geneveAirportSegmentsIds, hasLength(1));
    expect(geneveAirportSegmentsIds.first, 'RL_701');

    // Genève
    final geneve = servicePoints[1];
    final geneveSegmentIds = geneve.localRegulationSegmentIds;
    expect(geneveSegmentIds, hasLength(2));
    expect(geneveSegmentIds[0], 'RL_702');
    expect(geneveSegmentIds[1], 'RL_703');

    // Coppet
    final coppet = servicePoints[2];
    expect(coppet.localRegulationSegmentIds, isEmpty);
  });

  test('Test between brackets is parsed correctly', () {
    final journey = getJourney('T9999');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(6));
    expect(servicePoints[0].betweenBrackets, isTrue);
    expect(servicePoints[1].betweenBrackets, isFalse);
    expect(servicePoints[2].betweenBrackets, isFalse);
    expect(servicePoints[3].betweenBrackets, isFalse);
    expect(servicePoints[4].betweenBrackets, isFalse);
    expect(servicePoints[5].betweenBrackets, isFalse);
  });

  test('Test additional service points are parsed correctly', () {
    final journey = getJourney('T27');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(11));
    final additionalServicePoints = servicePoints.where((point) => point.isAdditional).toList();
    expect(additionalServicePoints, hasLength(8));

    expect(additionalServicePoints[0].name, 'Bern (Depot)');
    expect(additionalServicePoints[1].name, 'Bern Hidden Stop');
    expect(additionalServicePoints[2].name, 'Olten Ost (Abzw)');
    expect(additionalServicePoints[3].name, 'Olten VL');
    expect(additionalServicePoints[4].name, 'Olten Nord (Abzw)');
    expect(additionalServicePoints[5].name, 'Olten Tunnel (Spw)');
    expect(additionalServicePoints[6].name, 'Olten Hidden Stop');
    expect(additionalServicePoints[7].name, 'Dulliken (Depot)');

    // ADL speed update should ignore additional service points and land on closest JourneyPoints
    final advisedSpeedSegments = journey.metadata.advisedSpeedSegments.toList();
    expect(advisedSpeedSegments, hasLength(1));
    expect(advisedSpeedSegments[0].startOrder, 1600);
    expect(advisedSpeedSegments[0].endOrder, 3100);
  });

  test('Test shunting movement markers are parsed correctly', () {
    final journey = TestJourneyRepository.partialJourney('T29').journey;
    expect(journey.valid, true);

    final markers = journey.data.whereType<ShuntingMovement>().toList();
    expect(markers, hasLength(3));

    expect(markers[0].isStart, true);
    expect(markers[0].order, 0);
    expect(markers[1].isStart, false);
    expect(markers[1].order, 200000);
    expect(markers[2].isStart, true);
    expect(markers[2].order, 400000);
  });

  test('Test departure authorizations are parsed correctly', () {
    final journey = getJourney('T31');
    expect(journey.valid, true);

    final servicePoint = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoint, hasLength(6));

    final departureAuthorization0 = servicePoint[0].departureAuthorization;
    expect(departureAuthorization0, isNotNull);
    expect(departureAuthorization0?.hasDispatcherAuth, isTrue);
    expect(departureAuthorization0?.hasSmsAuth, isFalse);
    expect(departureAuthorization0?.text, '*');

    final departureAuthorization1 = servicePoint[1].departureAuthorization;
    expect(departureAuthorization1, isNotNull);
    expect(departureAuthorization1?.hasDispatcherAuth, isTrue);
    expect(departureAuthorization1?.hasSmsAuth, isTrue);
    expect(departureAuthorization1?.text, '* sms 2-4');

    final departureAuthorization2 = servicePoint[2].departureAuthorization;
    expect(departureAuthorization2, isNotNull);
    expect(departureAuthorization2?.hasDispatcherAuth, isFalse);
    expect(departureAuthorization2?.hasSmsAuth, isTrue);
    expect(departureAuthorization2?.text, 'sms <b>3-6</b>');

    final departureAuthorization3 = servicePoint[3].departureAuthorization;
    expect(departureAuthorization3, isNotNull);
    expect(departureAuthorization3?.hasDispatcherAuth, isFalse);
    expect(departureAuthorization3?.hasSmsAuth, isTrue);
    expect(departureAuthorization3?.text, 'sms 2-4 6,7');

    expect(servicePoint[4].departureAuthorization, isNull);

    final departureAuthorization5 = servicePoint[5].departureAuthorization;
    expect(departureAuthorization5, isNotNull);
    expect(departureAuthorization5?.hasDispatcherAuth, isFalse);
    expect(departureAuthorization5?.hasSmsAuth, isTrue);
    expect(departureAuthorization5?.text, 'sms *962 -967');
  });

  test('Test departure dispatch notification events are parsed correctly', () {
    checkDepartureDispatchNotification('T32', 3000, DepartureDispatchNotificationType.prepareForDepartureLong);
    checkDepartureDispatchNotification('T32', 5000, DepartureDispatchNotificationType.prepareForDepartureMiddle);
    checkDepartureDispatchNotification('T32', 7000, DepartureDispatchNotificationType.departureProvisionWithdrawn);
    checkDepartureDispatchNotification('T32', 9000, DepartureDispatchNotificationType.prepareForDepartureShort);
    checkDepartureDispatchNotification('T32', 11000, DepartureDispatchNotificationType.prepareForDeparture);
  });

  test('Test journey modifications are parsed correctly', () {
    final journey = getJourney('T35');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(5));
    expect(servicePoints[0].modification, isNull);
    expect(servicePoints[0].lastModificationDate, isNull);
    expect(servicePoints[0].lastModificationType, isNull);
    expect(servicePoints[0].hasModificationUpdated, false);
    expect(servicePoints[0].shouldHide, false);
    expect(servicePoints[0].isDeleted, false);
    expect(
      servicePoints[1].modification,
      Modification(
        identifier: 'CH00300T35_1_Normal_station',
        date: DateTime(2050, 1, 1),
        type: ModificationType.updated,
      ),
    );
    expect(servicePoints[1].lastModificationDate, DateTime(2050, 1, 1));
    expect(servicePoints[1].lastModificationType, ModificationType.updated);
    expect(servicePoints[1].hasModificationUpdated, true);
    expect(servicePoints[1].shouldHide, false);
    expect(servicePoints[1].isDeleted, false);
    expect(servicePoints[2].lastModificationDate, DateTime(2050, 1, 1));
    expect(servicePoints[2].lastModificationType, ModificationType.updated);
    expect(servicePoints[2].hasModificationUpdated, true);
    expect(servicePoints[2].shouldHide, false);
    expect(servicePoints[2].isDeleted, false);
    expect(servicePoints[3].lastModificationDate, DateTime(2050, 1, 1));
    expect(servicePoints[3].lastModificationType, ModificationType.updated);
    expect(servicePoints[3].hasModificationUpdated, true);
    expect(servicePoints[3].shouldHide, false);
    expect(servicePoints[3].isDeleted, false);
    expect(servicePoints[4].lastModificationDate, DateTime(2024, 1, 1));
    expect(servicePoints[4].lastModificationType, ModificationType.updated);
    expect(servicePoints[4].hasModificationUpdated, false);
    expect(servicePoints[4].shouldHide, false);
    expect(servicePoints[4].isDeleted, false);
    expect(
      servicePoints[4].modification,
      Modification(
        identifier: 'CH00900T35_1_Normal_station',
        date: DateTime(2024, 1, 1),
        type: ModificationType.updated,
      ),
    );

    final signals = journey.data.whereType<Signal>().toList();
    expect(signals, hasLength(5));
    expect(signals[0].modification, isNull);
    expect(signals[0].lastModificationDate, isNull);
    expect(signals[0].lastModificationType, isNull);
    expect(signals[0].hasModificationUpdated, false);
    expect(signals[0].shouldHide, false);
    expect(signals[0].isDeleted, false);
    expect(signals[1].lastModificationDate, DateTime(2050, 1, 1));
    expect(signals[1].lastModificationType, ModificationType.updated);
    expect(signals[1].hasModificationUpdated, true);
    expect(signals[1].shouldHide, false);
    expect(signals[1].isDeleted, false);
    expect(
      signals[1].modification,
      Modification(identifier: 'C1', date: DateTime(2050, 1, 1), type: ModificationType.updated),
    );
    expect(signals[2].lastModificationDate, DateTime(2050, 1, 1));
    expect(signals[2].lastModificationType, ModificationType.deleted);
    expect(signals[2].hasModificationUpdated, false);
    expect(signals[2].shouldHide, false);
    expect(signals[2].isDeleted, true);
    expect(
      signals[2].modification,
      Modification(identifier: 'D1', date: DateTime(2050, 1, 1), type: .deleted),
    );
    expect(signals[3].lastModificationDate, DateTime(2024, 1, 1));
    expect(signals[3].lastModificationType, ModificationType.updated);
    expect(signals[3].hasModificationUpdated, false);
    expect(signals[3].shouldHide, false);
    expect(signals[3].isDeleted, false);
    expect(signals[4].lastModificationDate, DateTime(2024, 1, 1));
    expect(signals[4].lastModificationType, ModificationType.deleted);
    expect(signals[4].hasModificationUpdated, false);
    expect(signals[4].shouldHide, true);
    expect(signals[4].isDeleted, true);

    final protectionSections = journey.data.whereType<ProtectionSection>().toList();
    expect(protectionSections, hasLength(5));
    expect(protectionSections[0].modification, isNull);
    expect(protectionSections[0].lastModificationDate, isNull);
    expect(protectionSections[0].lastModificationType, isNull);
    expect(protectionSections[0].hasModificationUpdated, false);
    expect(protectionSections[0].shouldHide, false);
    expect(protectionSections[0].isDeleted, false);
    expect(protectionSections[1].lastModificationDate, DateTime(2050, 1, 1));
    expect(protectionSections[1].lastModificationType, ModificationType.updated);
    expect(protectionSections[1].hasModificationUpdated, true);
    expect(protectionSections[1].shouldHide, false);
    expect(protectionSections[1].isDeleted, false);
    expect(
      protectionSections[1].modification,
      Modification(
        identifier: 'T35_1_Normal_station_370.0',
        date: DateTime(2050, 1, 1),
        type: ModificationType.updated,
      ),
    );
    expect(protectionSections[2].lastModificationDate, DateTime(2050, 1, 1));
    expect(protectionSections[2].lastModificationType, ModificationType.deleted);
    expect(protectionSections[2].hasModificationUpdated, false);
    expect(protectionSections[2].shouldHide, false);
    expect(protectionSections[2].isDeleted, true);
    expect(protectionSections[3].lastModificationDate, DateTime(2024, 1, 1));
    expect(protectionSections[3].lastModificationType, ModificationType.updated);
    expect(protectionSections[3].hasModificationUpdated, false);
    expect(protectionSections[3].shouldHide, false);
    expect(protectionSections[3].isDeleted, false);
    expect(protectionSections[4].lastModificationDate, DateTime(2024, 1, 1));
    expect(protectionSections[4].lastModificationType, ModificationType.deleted);
    expect(protectionSections[4].hasModificationUpdated, false);
    expect(protectionSections[4].shouldHide, true);
    expect(protectionSections[4].isDeleted, true);
    expect(
      protectionSections[4].modification,
      Modification(
        identifier: 'T35_1_Normal_station_970.0',
        date: DateTime(2024, 1, 1),
        type: .deleted,
      ),
    );

    final curvePoints = journey.data.whereType<CurvePoint>().toList();
    expect(curvePoints, hasLength(5));
    expect(curvePoints[0].modification, isNull);
    expect(curvePoints[0].lastModificationDate, isNull);
    expect(curvePoints[0].lastModificationType, isNull);
    expect(curvePoints[0].hasModificationUpdated, false);
    expect(curvePoints[0].shouldHide, false);
    expect(curvePoints[0].isDeleted, false);
    expect(curvePoints[1].lastModificationDate, DateTime(2050, 1, 1));
    expect(curvePoints[1].lastModificationType, ModificationType.updated);
    expect(curvePoints[1].hasModificationUpdated, true);
    expect(curvePoints[1].shouldHide, false);
    expect(curvePoints[1].isDeleted, false);
    expect(
      curvePoints[1].modification,
      Modification(
        identifier: '871EC7BF49524D868B0D6B6F67544EDD',
        date: DateTime(2050, 1, 1),
        type: ModificationType.updated,
      ),
    );
    expect(curvePoints[2].lastModificationDate, DateTime(2050, 1, 1));
    expect(curvePoints[2].lastModificationType, ModificationType.deleted);
    expect(curvePoints[2].hasModificationUpdated, false);
    expect(curvePoints[2].shouldHide, false);
    expect(curvePoints[2].isDeleted, true);
    expect(curvePoints[3].lastModificationDate, DateTime(2024, 1, 1));
    expect(curvePoints[3].lastModificationType, ModificationType.updated);
    expect(curvePoints[3].hasModificationUpdated, false);
    expect(curvePoints[3].shouldHide, false);
    expect(curvePoints[3].isDeleted, false);
    expect(curvePoints[4].lastModificationDate, DateTime(2024, 1, 1));
    expect(curvePoints[4].lastModificationType, ModificationType.deleted);
    expect(curvePoints[4].hasModificationUpdated, false);
    expect(curvePoints[4].shouldHide, true);
    expect(curvePoints[4].isDeleted, true);

    final speedChanges = journey.data.whereType<SpeedChange>().toList();
    expect(speedChanges, hasLength(5));
    expect(speedChanges[0].modification, isNull);
    expect(speedChanges[0].lastModificationDate, isNull);
    expect(speedChanges[0].lastModificationType, isNull);
    expect(speedChanges[0].hasModificationUpdated, false);
    expect(speedChanges[0].shouldHide, false);
    expect(speedChanges[0].isDeleted, false);
    expect(speedChanges[1].lastModificationDate, DateTime(2050, 1, 1));
    expect(speedChanges[1].lastModificationType, ModificationType.updated);
    expect(speedChanges[1].hasModificationUpdated, true);
    expect(speedChanges[1].shouldHide, false);
    expect(speedChanges[1].isDeleted, false);
    expect(
      speedChanges[1].modification,
      Modification(
        identifier: 'T35_1_Normal_station_360.0',
        date: DateTime(2050, 1, 1),
        type: ModificationType.updated,
      ),
    );
    expect(speedChanges[2].lastModificationDate, DateTime(2050, 1, 1));
    expect(speedChanges[2].lastModificationType, ModificationType.deleted);
    expect(speedChanges[2].hasModificationUpdated, false);
    expect(speedChanges[2].shouldHide, false);
    expect(speedChanges[2].isDeleted, true);
    expect(speedChanges[3].lastModificationDate, DateTime(2024, 1, 1));
    expect(speedChanges[3].lastModificationType, ModificationType.updated);
    expect(speedChanges[3].hasModificationUpdated, false);
    expect(speedChanges[3].shouldHide, false);
    expect(speedChanges[3].isDeleted, false);
    expect(speedChanges[4].lastModificationDate, DateTime(2024, 1, 1));
    expect(speedChanges[4].lastModificationType, ModificationType.deleted);
    expect(speedChanges[4].hasModificationUpdated, false);
    expect(speedChanges[4].shouldHide, true);
    expect(speedChanges[4].isDeleted, true);
  });

  test('Test deleted line speed changes are not added to metadata', () {
    final journey = getJourney('T35');
    expect(journey.valid, true);

    final lineSpeedKeys = journey.metadata.lineSpeeds.keys.toList();
    expect(lineSpeedKeys, hasLength(8));
    expect(lineSpeedKeys.contains(560), isFalse);
    expect(lineSpeedKeys.contains(960), isFalse);
  });

  test('Test correct short term changes parsed', () {
    final journey = getJourney('T36');
    expect(journey.valid, true);

    final shortTermChanges = journey.metadata.shortTermChanges.toList(growable: false);
    final servicePoints = journey.data.whereType<ServicePoint>().toList(growable: false);
    expect(shortTermChanges, hasLength(5));
    expect(
      shortTermChanges[0],
      equals(EndDestinationChange(startOrder: 1600, endOrder: 1600, startData: servicePoints[11])),
    );
    expect(
      shortTermChanges[1],
      equals(EndDestinationChange(startOrder: 2000, endOrder: 2000, startData: servicePoints[15])),
    );
    expect(shortTermChanges[2], equals(PassToStopChange(startOrder: 700, endOrder: 700, startData: servicePoints[4])));
    expect(
      shortTermChanges[3],
      equals(StopToPassChange(startOrder: 1200, endOrder: 1200, startData: servicePoints[7])),
    );
    expect(
      shortTermChanges[4],
      equals(TrainRunReroutingChange(startOrder: 1500, endOrder: 1700, startData: servicePoints[10])),
    );
  });

  test('Test correct suspicious segments parsed in T40', () {
    final journey = getJourney('T40');
    expect(journey.valid, isTrue);

    final suspiciousSegments = journey.metadata.suspiciousSegments;
    expect(suspiciousSegments, hasLength(2));

    expect(suspiciousSegments[0].startOrder, 1400);
    expect(suspiciousSegments[0].endOrder, 200000);
    expect(suspiciousSegments[1].startOrder, 202300);
    expect(suspiciousSegments[1].endOrder, 302000);
  });

  test('Test suspicious journey points replace all journey points in suspicious segments for T40', () {
    final journey = getJourney('T40');
    expect(journey.valid, isTrue);

    final suspiciousPoints = journey.data.whereType<SuspiciousJourneyPoint>().toList()
      ..sort((a, b) => a.order.compareTo(b.order));

    // One SuspiciousJourneyPoint per suspicious segment, placed at the segment's startOrder.
    // T40_2 (segment index 1, suspicious): single point at calculateOrder(1, 0)
    // T40_4 (segment index 3, suspicious): single point at calculateOrder(3, 0)
    expect(suspiciousPoints, hasLength(2));

    expect(suspiciousPoints[0].order, 1400);
    expect(suspiciousPoints[0].kilometre, equals([]));
    expect(suspiciousPoints[0].spId, equals('T40_2'));

    expect(suspiciousPoints[1].order, 202300);
    expect(suspiciousPoints[1].kilometre, equals([]));
    expect(suspiciousPoints[1].spId, equals('T40_4'));

    // No regular BaseData should exist within the segment
    final suspiciousSegments = journey.metadata.suspiciousSegments;
    final dataInSuspiciousSegments = journey.data.where(
      (p) => p is! SuspiciousJourneyPoint && suspiciousSegments.any((s) => s.appliesToOrder(p.order)),
    );
    expect(dataInSuspiciousSegments, isEmpty);
  });

  test('Test invalid sp is parsed as suspicious segment in T42 event', () {
    final testJourneys = TestJourneyRepository.getFromClientTestResources(filter: 'T42_invalid_sp').toList();

    expect(testJourneys, hasLength(2));
    final journey1 = testJourneys[0].journey;
    expect(journey1.valid, isTrue);
    final suspiciousSegments = journey1.metadata.suspiciousSegments;
    expect(suspiciousSegments, hasLength(0));

    final journey2 = testJourneys[1].journey;
    expect(journey2.valid, isTrue);
    final suspiciousSegments2 = journey2.metadata.suspiciousSegments;
    expect(suspiciousSegments2, hasLength(1));
    expect(suspiciousSegments2.first.startOrder, 100000);

    // Check that all points after the suspicious segment are removed
    expect(journey2.data, hasLength(11));
    expect(journey2.data.last, isA<SuspiciousJourneyPoint>());
  });

  test('Test sequential additional speed restrictions are parsed correctly', () async {
    final journey = getJourney('T43');
    final speedRestrictions = journey.data
        .where((it) => it.dataType == .additionalSpeedRestriction)
        .cast<AdditionalSpeedRestrictionData>()
        .toList();

    expect(journey.valid, true);
    expect(speedRestrictions, hasLength(6));

    expect(speedRestrictions[0].restrictions, hasLength(2));
    expect(speedRestrictions[1].restrictions, hasLength(1));
    expect(speedRestrictions[2].restrictions, hasLength(2));
    expect(speedRestrictions[3].restrictions, hasLength(1));
    expect(speedRestrictions[4].restrictions, hasLength(1));
    expect(speedRestrictions[5].restrictions, hasLength(1));

    expect(speedRestrictions[0].speed, 80);
    expect(speedRestrictions[0].kmFrom, 58.840);
    expect(speedRestrictions[0].kmTo, 56.062);
  });

  test('Test nsp signals', () async {
    final journey = getJourney('T45');
    expect(journey.valid, true);

    final signals = journey.data.whereType<Signal>().toList();
    expect(signals, hasLength(9));

    expect(signals[0].functions[0], SignalFunction.exit);
    expect(signals[1].functions[0], SignalFunction.block);
    expect(signals[2].functions[0], SignalFunction.intermediate);
    expect(signals[3].functions[0], SignalFunction.entry);
    expect(signals[4].functions[0], SignalFunction.etcsStopSign);
    expect(signals[5].functions[0], SignalFunction.etcsStopSign);
    expect(signals[6].functions[0], SignalFunction.intermediate);
    expect(signals[7].functions[0], SignalFunction.etcsStopSign);
    expect(signals[8].functions[0], SignalFunction.trackEndSignal);

    // Ensure NSP track equipment segments are classified per ETCS stop sign so UI filters can rely on them.
    final nonStandardSegments = journey.metadata.nonStandardTrackEquipmentSegments;
    final ess1 = signals[4];
    final ess2 = signals[5];
    final ess3 = signals[7];

    expect(nonStandardSegments.isInEtcsLevel2ConventionalSpeedSegment(ess1.order), isTrue);
    expect(nonStandardSegments.isInEtcsLevel2ExtendedSpeedSegment(ess1.order), isFalse);

    expect(nonStandardSegments.isInEtcsLevel2ConventionalSpeedSegment(ess2.order), isFalse);
    expect(nonStandardSegments.isInEtcsLevel2ExtendedSpeedSegment(ess2.order), isTrue);

    expect(nonStandardSegments.isInEtcsLevel2ConventionalSpeedSegment(ess3.order), isFalse);
    expect(nonStandardSegments.isInEtcsLevel2ExtendedSpeedSegment(ess3.order), isTrue);
  });

  test('Test fixed point relevance', () async {
    final journey = getJourney('T51');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(5));

    expect(servicePoints[0].arrivalDepartureTime?.fixedPointRelevance, false);
    expect(servicePoints[1].arrivalDepartureTime?.fixedPointRelevance, false);
    expect(servicePoints[2].arrivalDepartureTime?.fixedPointRelevance, true);
    expect(servicePoints[3].arrivalDepartureTime?.fixedPointRelevance, true);
    expect(servicePoints[4].arrivalDepartureTime?.fixedPointRelevance, true);
  });

  test('Test switchback station parsing', () async {
    final journey = getJourney('T56');
    expect(journey.valid, true);

    final servicePoints = journey.data.whereType<ServicePoint>().toList();
    expect(servicePoints, hasLength(8));

    final switchbackMap = journey.metadata.switchbackStationMap;
    expect(switchbackMap, hasLength(6));

    expect(switchbackMap[servicePoints[0]], null);
    expect(switchbackMap[servicePoints[1]], isA<SwitchbackStation>());
    expect((switchbackMap[servicePoints[1]] as SwitchbackStation).station, servicePoints[1]);
    expect((switchbackMap[servicePoints[1]] as SwitchbackStation).counterpartStation, servicePoints[2]);
    expect((switchbackMap[servicePoints[1]] as SwitchbackStation).isArrival, true);
    expect(switchbackMap[servicePoints[2]], isA<SwitchbackStation>());
    expect((switchbackMap[servicePoints[2]] as SwitchbackStation).station, servicePoints[2]);
    expect((switchbackMap[servicePoints[2]] as SwitchbackStation).counterpartStation, servicePoints[1]);
    expect((switchbackMap[servicePoints[2]] as SwitchbackStation).isDeparture, true);
    expect(switchbackMap[servicePoints[3]], isA<SwitchbackStation>());
    expect(switchbackMap[servicePoints[4]], isA<SwitchbackStation>());
    expect(switchbackMap[servicePoints[5]], isA<SwitchbackStation>());
    expect(switchbackMap[servicePoints[6]], isA<SwitchbackStation>());
    expect(switchbackMap[servicePoints[7]], null);
  });
}

void _checkTrainSeriesSpeed<T extends Speed>(
  TrainSeriesSpeed actual, {
  required String expected,
  required TrainSeries trainSeries,
  int? brakeSeries,
  bool? reduced,
  String? text,
}) {
  expect(actual.speed, isA<T>());
  expect(actual.speed, equals(Speed.parse(expected)));

  expect(trainSeries, equals(actual.trainSeries));
  expect(actual.brakedWeightPercentage, equals(brakeSeries));
  expect(actual.text, equals(text));
  if (reduced != null) expect(actual.reduced, equals(reduced));
}
