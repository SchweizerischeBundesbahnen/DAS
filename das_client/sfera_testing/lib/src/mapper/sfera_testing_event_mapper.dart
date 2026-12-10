import 'package:sfera_testing/src/model/sfera_testing_event.dart';
import 'package:sfera/component.dart';

class SferaTestingEventMapper._() {
  static const String _groupName = 'uxTesting';
  static const String _koa = 'koa';
  static const String _warn = 'warn';
  static const String _connectivity = 'connectivity';
  static const String _formation = 'formation';

  static List<SferaTestingEvent> map(GenericNetworkSpecificEvent event) {
    if (event.groupName != _groupName) return [];

    final parameters = event.parameters;
    final events = <SferaTestingEvent>[];
    for (final name in const [_koa, _warn, _connectivity]) {
      final value = parameters[name];
      if (value != null) events.add(SferaTestingEvent(name: name, value: value));
    }
    if (parameters.containsKey(_formation)) {
      events.add(const SferaTestingEvent(name: _formation, value: ''));
    }
    return events;
  }
}
