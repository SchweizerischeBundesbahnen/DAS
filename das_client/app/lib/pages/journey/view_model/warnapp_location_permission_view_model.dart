import 'dart:async';

import 'package:app/pages/journey/view_model/journey_aware_view_model.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:app/util/app_lifecycle_view_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

final _log = Logger('WarnappLocationPermissionViewModel');

class WarnappLocationPermissionViewModel extends JourneyAwareViewModel {
  WarnappLocationPermissionViewModel({
    required this.ruFeatureProvider,
    required this.appLifecycleViewModel,
    required this.geolocatorPlatform,
    super.journeyViewModel,
  }) {
    _initOnResumed();
  }

  final RuFeatureProvider ruFeatureProvider;
  final AppLifecycleViewModel appLifecycleViewModel;
  final GeolocatorPlatform geolocatorPlatform;

  final _rxPermissionDenied = BehaviorSubject<bool>.seeded(false);
  StreamSubscription<void>? _onResumedSubscription;

  Stream<bool> get permissionDenied => _rxPermissionDenied.stream;

  bool get isPermissionDenied => _rxPermissionDenied.value;

  void resetPermissionDenied() {
    _rxPermissionDenied.add(false);
  }

  Future<bool> openAppSettings() => geolocatorPlatform.openAppSettings();

  void _initOnResumed() {
    _onResumedSubscription = appLifecycleViewModel.onResumed.listen((_) {
      if (lastJourney != null) {
        _checkPermission();
      }
    });
  }

  @override
  void onJourneyChanged(Journey? journey) async {
    if (journey == null) {
      _rxPermissionDenied.add(false);
      return;
    }
    await _checkPermission();
  }

  Future<void> _checkPermission() async {
    final isWarnappEnabled = await ruFeatureProvider.isRuFeatureEnabled(.warnapp);
    if (!isWarnappEnabled) {
      _rxPermissionDenied.add(false);
      return;
    }

    var permission = await geolocatorPlatform.checkPermission();
    if (permission != .whileInUse && permission != .always) {
      _log.fine('Location permission not granted ($permission). Requesting permission...');
      permission = await geolocatorPlatform.requestPermission();
    }

    if (permission != .whileInUse && permission != .always) {
      _log.info('Location permission denied ($permission). Emitting permissionDenied true.');
      _rxPermissionDenied.add(true);
    } else {
      _rxPermissionDenied.add(false);
    }
  }

  @override
  void dispose() {
    _onResumedSubscription?.cancel();
    _rxPermissionDenied.close();
    super.dispose();
  }
}
