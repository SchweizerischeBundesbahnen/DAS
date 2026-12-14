import 'package:flutter_test/flutter_test.dart';
import 'package:sfera/component.dart';

void main() {
  final r120 = BrakeSeries(trainSeries: .R, brakedWeightPercentage: 120);
  final a80 = BrakeSeries(trainSeries: .A, brakedWeightPercentage: 80);

  TrainSeriesSpeed speed(TrainSeries series, String value, {String? text, int? brakedWeightPercentage}) =>
      TrainSeriesSpeed(
        trainSeries: series,
        speed: Speed.parse(value),
        text: text,
        brakedWeightPercentage: brakedWeightPercentage,
      );

  ServicePoint servicePoint({
    List<TrainSeriesSpeed>? graduatedSpeedInfo,
    List<StationProperty> properties = const [],
    List<TrainSeriesSpeed>? localSpeeds,
  }) => ServicePoint(
    name: 'Bern',
    abbreviation: 'BN',
    locationCode: '3000',
    order: 100,
    kilometre: [1.0],
    graduatedSpeedInfo: graduatedSpeedInfo,
    properties: properties,
    localSpeeds: localSpeeds,
  );

  test('relevantGraduatedSpeedInfo_whenGraduatedSpeedInfoIsNull_thenReturnsEmpty', () {
    // GIVEN
    final sp = servicePoint();

    // WHEN
    final result = sp.relevantGraduatedSpeedInfo(r120);

    // THEN
    expect(result, isEmpty);
  });

  test('relevantGraduatedSpeedInfo_whenBrakeSeriesIsNull_thenReturnsEmpty', () {
    // GIVEN
    final sp = servicePoint(graduatedSpeedInfo: [speed(.R, '60', text: 'info')]);

    // WHEN
    final result = sp.relevantGraduatedSpeedInfo(null);

    // THEN
    expect(result, isEmpty);
  });

  test('relevantGraduatedSpeedInfo_whenMultipleTrainSeries_thenReturnsOnlyMatchingTrainSeries', () {
    // GIVEN
    final matching = speed(.R, '60', text: 'info');
    final other = speed(.A, '70', text: 'other');
    final sp = servicePoint(graduatedSpeedInfo: [matching, other]);

    // WHEN
    final resultR = sp.relevantGraduatedSpeedInfo(r120);
    final resultA = sp.relevantGraduatedSpeedInfo(a80);

    // THEN
    expect(resultR, [matching]);
    expect(resultA, [other]);
  });

  test('relevantGraduatedSpeedInfo_whenEntryHasNoText_thenIgnoresEntry', () {
    // GIVEN
    final sp = servicePoint(graduatedSpeedInfo: [speed(.R, '60')]);

    // WHEN
    final result = sp.relevantGraduatedSpeedInfo(r120);

    // THEN
    expect(result, isEmpty);
  });

  test('propertiesFor_whenPropertiesHaveNoSpeeds_thenIncludesThem', () {
    // GIVEN
    const noSpeeds = StationProperty(text: 'a');
    const emptySpeeds = StationProperty(text: 'b', speeds: []);
    final sp = servicePoint(properties: [noSpeeds, emptySpeeds]);

    // WHEN
    final withBrakeSeries = sp.propertiesFor(r120);
    final withoutBrakeSeries = sp.propertiesFor(null);

    // THEN
    expect(withBrakeSeries, [noSpeeds, emptySpeeds]);
    expect(withoutBrakeSeries, [noSpeeds, emptySpeeds]);
  });

  test('propertiesFor_whenSpeedsMatchBrakeSeries_thenIncludesProperty', () {
    // GIVEN
    final property = StationProperty(text: 'a', speeds: [speed(.R, '40')]);
    final sp = servicePoint(properties: [property]);

    // WHEN
    final result = sp.propertiesFor(r120);

    // THEN
    expect(result, [property]);
  });

  test('propertiesFor_whenSpeedsAreForOtherTrainSeries_thenExcludesProperty', () {
    // GIVEN
    final property = StationProperty(text: 'a', speeds: [speed(.A, '40')]);
    final sp = servicePoint(properties: [property]);

    // WHEN
    final withBrakeSeries = sp.propertiesFor(r120);
    final withoutBrakeSeries = sp.propertiesFor(null);

    // THEN
    expect(withBrakeSeries, isEmpty);
    expect(withoutBrakeSeries, isEmpty);
  });

  test('propertiesFor_whenBrakedWeightPercentageDiffers_thenExcludesProperty', () {
    // GIVEN
    final property = StationProperty(text: 'a', speeds: [speed(.R, '40', brakedWeightPercentage: 150)]);
    final sp = servicePoint(properties: [property]);

    // WHEN
    final result = sp.propertiesFor(r120);

    // THEN
    expect(result, isEmpty);
  });

  test('propertiesFor_whenBrakedWeightPercentageMatchesExactly_thenIncludesProperty', () {
    // GIVEN
    final property = StationProperty(text: 'a', speeds: [speed(.R, '40', brakedWeightPercentage: 120)]);
    final sp = servicePoint(properties: [property]);

    // WHEN
    final result = sp.propertiesFor(r120);

    // THEN
    expect(result, [property]);
  });

  test('allStaticSpeeds_whenNoSpeeds_thenIsEmpty', () {
    // GIVEN
    final sp = servicePoint();

    // WHEN
    final result = sp.allStaticSpeeds;

    // THEN
    expect(result, isEmpty);
  });

  test('allStaticSpeeds_whenLocalGraduatedAndPropertySpeeds_thenCombinesAll', () {
    // GIVEN
    final local = speed(.R, '80');
    final graduated = speed(.R, '60', text: 'info');
    final propertySpeed1 = speed(.A, '40');
    final propertySpeed2 = speed(.R, '30');
    final sp = servicePoint(
      localSpeeds: [local],
      graduatedSpeedInfo: [graduated],
      properties: [
        StationProperty(text: 'a', speeds: [propertySpeed1, propertySpeed2]),
        const StationProperty(text: 'no speeds'),
      ],
    );

    // WHEN
    final result = sp.allStaticSpeeds;

    // THEN
    expect(result, [local, graduated, propertySpeed1, propertySpeed2]);
  });
}
