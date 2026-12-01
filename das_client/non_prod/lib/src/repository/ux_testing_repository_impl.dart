import 'dart:async';

import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

import 'package:non_prod/src/model/ux_testing_event.dart';
import 'package:non_prod/src/repository/ux_testing_repository.dart';

class UxTestingRepositoryImpl({required final SferaRepository _sferaRepo}) implements UxTestingRepository {
  this {
    _init();
  }

  static const String groupName = 'uxTesting';

  static const String _koa = 'koa';
  static const String _warn = 'warn';
  static const String _connectivity = 'connectivity';
  static const String _formation = 'formation';

  final _rxEvents = BehaviorSubject<UxTestingEvent?>.seeded(null);
  StreamSubscription<GenericNetworkSpecificEvent?>? _subscription;

  @override
  Stream<UxTestingEvent?> get events => _rxEvents.stream;

  @override
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _rxEvents.close();
  }

  void _init() {
    _subscription = _sferaRepo.genericNetworkSpecificEventStream.listen(_onNetworkSpecificEvent);
  }

  void _onNetworkSpecificEvent(GenericNetworkSpecificEvent? event) {
    if (event == null) {
      _rxEvents.add(null);
      return;
    }
    if (event.groupName != groupName) return;

    final parameters = event.parameters;
    for (final name in const [_koa, _warn, _connectivity]) {
      final value = parameters[name];
      if (value != null) _rxEvents.add(UxTestingEvent(name: name, value: value));
    }
    if (parameters.containsKey(_formation)) {
      _rxEvents.add(const UxTestingEvent(name: _formation, value: ''));
    }
  }
}
