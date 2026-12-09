import 'dart:async';

import 'package:app/non_prod/non_prod_view_model.dart';
import 'package:app/pages/journey/journey_screen/header/view_model/connectivity_view_model.dart';
import 'package:collection/collection.dart';
import 'package:formation/component.dart';
import 'package:non_prod/component.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

class NonProdViewModelImpl({
  required final SferaTestingRepository _sferaTestingRepo,
  required final SferaRepository _sferaRepo,
  required final FormationRepository _formationRepository,
}) implements NonProdViewModel {
  this {
    _init();
  }

  StreamSubscription? _eventSubscription;

  final _rxSferaTestingEvents = PublishSubject<SferaTestingEvent>();
  final _rxConnectivityDisplayStatus = BehaviorSubject<ConnectivityDisplayStatus?>.seeded(null);

  @override
  Stream<ConnectivityDisplayStatus?> get connectivityDisplayStatus => _rxConnectivityDisplayStatus.stream;

  @override
  late final Stream<void> warnappEvents = _rxSferaTestingEvents.stream.where((event) => event.isWarn).map((_) {});

  void dispose() {
    _eventSubscription?.cancel();
    _eventSubscription = null;
    _rxSferaTestingEvents.close();
    _rxConnectivityDisplayStatus.close();
  }

  void _init() {
    _eventSubscription = _sferaTestingRepo.testingEvents.listen((data) {
      if (data == null) {
        return;
      } else if (data.isKoa) {
        // koa events are handled by [CustomerOrientedDepartureRepository] of non prod component.
        return;
      } else if (data.isConnectivity) {
        _rxConnectivityDisplayStatus.add(data.toConnectivityDisplayStatus());
      } else if (data.isFormation) {
        _handleFormationEvent();
      }

      _rxSferaTestingEvents.add(data);
    });
  }

  void _handleFormationEvent() {
    final connectedTrain = _sferaRepo.connectedTrain;
    if (connectedTrain != null) {
      _formationRepository.reloadFormation(
        connectedTrain.trainNumber,
        connectedTrain.companyCode,
        connectedTrain.operatingDay ?? connectedTrain.date,
      );
    }
  }
}

extension _SferaTestingEventX on SferaTestingEvent {
  ConnectivityDisplayStatus? toConnectivityDisplayStatus() {
    var valueToCheck = value;
    if (valueToCheck == 'wifi') valueToCheck = 'connectedWifi';
    return ConnectivityDisplayStatus.values.firstWhereOrNull((status) => status.name == valueToCheck);
  }
}
