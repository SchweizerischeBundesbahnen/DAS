import 'package:flutter_test/flutter_test.dart';
import 'package:sfera_testing/src/mapper/sfera_testing_event_mapper.dart';
import 'package:sfera_testing/src/model/sfera_testing_event.dart';
import 'package:sfera/component.dart';

void main() {
  group('SferaTestingEventMapper', () {
    test('map_whenAllParametersArePresent_thenReturnsEventsInFixedOrder', () {
      // GIVEN
      final event = GenericNetworkSpecificEvent(
        groupName: 'uxTesting',
        parameters: {'formation': 'ignored', 'connectivity': 'wifi', 'unknown': 'x', 'warn': 'true', 'koa': 'wait'},
      );

      // WHEN
      final result = SferaTestingEventMapper.map(event);

      // THEN
      expect(result, [
        SferaTestingEvent(name: 'koa', value: 'wait'),
        SferaTestingEvent(name: 'warn', value: 'true'),
        SferaTestingEvent(name: 'connectivity', value: 'wifi'),
        SferaTestingEvent(name: 'formation', value: ''),
      ]);
    });

    test('map_whenOnlyOneParameterIsPresent_thenReturnsOnlyItsEvent', () {
      for (final parameter in const ['koa', 'warn', 'connectivity']) {
        // GIVEN
        final event = GenericNetworkSpecificEvent(groupName: 'uxTesting', parameters: {parameter: 'value'});

        // WHEN
        final result = SferaTestingEventMapper.map(event);

        // THEN
        expect(result, [SferaTestingEvent(name: parameter, value: 'value')]);
      }
    });

    test('map_whenParameterValuesAreEmpty_thenPreservesEmptyValues', () {
      // GIVEN
      final event = GenericNetworkSpecificEvent(
        groupName: 'uxTesting',
        parameters: {'koa': '', 'warn': '', 'connectivity': ''},
      );

      // WHEN
      final result = SferaTestingEventMapper.map(event);

      // THEN
      expect(result, [
        SferaTestingEvent(name: 'koa', value: ''),
        SferaTestingEvent(name: 'warn', value: ''),
        SferaTestingEvent(name: 'connectivity', value: ''),
      ]);
    });

    test('map_whenFormationIsPresent_thenReturnsEmptyValueRegardlessOfItsContents', () {
      for (final value in const ['', 'ignored']) {
        // GIVEN
        final event = GenericNetworkSpecificEvent(groupName: 'uxTesting', parameters: {'formation': value});

        // WHEN
        final result = SferaTestingEventMapper.map(event);

        // THEN
        expect(result, [SferaTestingEvent(name: 'formation', value: '')]);
      }
    });

    test('map_whenNoRecognizedParametersArePresent_thenReturnsNoEvents', () {
      // GIVEN
      final event = GenericNetworkSpecificEvent(groupName: 'uxTesting', parameters: {'unknown': 'value'});

      // WHEN
      final result = SferaTestingEventMapper.map(event);

      // THEN
      expect(result, isEmpty);
    });

    test('map_whenGroupIsNotUxTesting_thenReturnsNoEvents', () {
      for (final groupName in const [null, '', 'otherGroup', 'warnAppMsg', 'UXTesting']) {
        // GIVEN
        final event = GenericNetworkSpecificEvent(groupName: groupName, parameters: {'koa': 'call', 'formation': 'x'});

        // WHEN
        final result = SferaTestingEventMapper.map(event);

        // THEN
        expect(result, isEmpty);
      }
    });
  });
}
