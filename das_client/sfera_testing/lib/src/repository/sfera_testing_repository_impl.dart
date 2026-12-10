import 'dart:async';

import 'package:sfera_testing/src/mapper/sfera_testing_event_mapper.dart';
import 'package:sfera_testing/src/model/sfera_testing_event.dart';
import 'package:sfera_testing/src/repository/sfera_testing_repository.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

class SferaTestingRepositoryImpl({required final SferaRepository _sferaRepo}) implements SferaTestingRepository {
  this {
    _init();
  }

  static const String _warnappGroupName = 'warnAppMsg';

  final _rxEvents = BehaviorSubject<SferaTestingEvent?>.seeded(null);
  final _rxWarnappEvents = PublishSubject<void>();
  StreamSubscription<GenericNetworkSpecificEvent?>? _subscription;

  @override
  Stream<SferaTestingEvent?> get testingEvents => _rxEvents.stream;

  @override
  Stream<void> get warnappEvents => _rxWarnappEvents.stream;

  @override
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _rxEvents.close();
    _rxWarnappEvents.close();
  }

  void _init() {
    _subscription = _sferaRepo.genericNetworkSpecificEventStream.listen(_onNetworkSpecificEvent);
  }

  void _onNetworkSpecificEvent(GenericNetworkSpecificEvent? event) {
    if (event == null) {
      _rxEvents.add(null);
      return;
    }
    if (event.groupName == _warnappGroupName) {
      _rxWarnappEvents.add(null);
      return;
    }
    for (final testingEvent in SferaTestingEventMapper.map(event)) {
      _rxEvents.add(testingEvent);
    }
  }
}
