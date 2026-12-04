import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:logging/logging.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:warnapp/src/data/motion_data.dart';
import 'package:warnapp/src/motion_data_listener.dart';
import 'package:warnapp/src/motion_data_service.dart';

final _log = Logger('DeviceMotionDataService');

class DeviceMotionDataService implements MotionDataService {
  DeviceMotionDataService({
    this.samplingPeriod = const Duration(microseconds: 16666), // 60 hz
    this.permissionPollInterval = const Duration(seconds: 1),
    GeolocatorPlatform? geolocatorPlatform,
  }) : _geolocatorPlatform = geolocatorPlatform ?? GeolocatorPlatform.instance;

  final Duration samplingPeriod;
  final Duration permissionPollInterval;
  final GeolocatorPlatform _geolocatorPlatform;

  MotionDataListener? _motionDataListener;
  MotionData _motionData = MotionData();
  bool _isStarted = false;

  StreamSubscription? _gyroSubscription;
  StreamSubscription? _accelerometerSubscription;
  StreamSubscription? _locationSubscription;
  Timer? _permissionCheckTimer;

  @override
  void start(MotionDataListener listener) {
    _isStarted = true;
    _motionDataListener = listener;
    _motionData = MotionData();

    _gyroSubscription?.cancel();
    _gyroSubscription = gyroscopeEventStream(samplingPeriod: samplingPeriod).listen(
      (event) {
        _motionData.gyroscopeEvent = event;
        _handleNotify();
      },
      onError: (error) {
        _log.severe('Error listening to gyro stream', error);
      },
      cancelOnError: true,
    );

    _accelerometerSubscription?.cancel();
    _accelerometerSubscription = accelerometerEventStream(samplingPeriod: samplingPeriod).listen(
      (event) {
        _motionData.accelerometerEvent = event;
        _handleNotify();
      },
      onError: (error) {
        _log.severe('Error listening to accelerometer stream', error);
      },
      cancelOnError: true,
    );

    _initializeLocation();
  }

  void _initializeLocation() {
    _log.fine('Initializing location updates...');
    _locationSubscription?.cancel();
    _locationSubscription = null;
    _permissionCheckTimer?.cancel();
    _permissionCheckTimer = null;

    _checkPermissionAndStartLocation();
  }

  Future<void> _checkPermissionAndStartLocation() async {
    try {
      final permission = await _geolocatorPlatform.checkPermission();
      if (!_isStarted) return;

      if (_isPermissionGranted(permission)) {
        _startLocationStream();
      } else {
        _waitForPermission();
      }
    } catch (e, st) {
      _log.warning('Error checking location permission', e, st);
      if (_isStarted) {
        _waitForPermission();
      }
    }
  }

  bool _isPermissionGranted(LocationPermission permission) {
    return permission == LocationPermission.whileInUse || permission == LocationPermission.always;
  }

  void _waitForPermission() {
    if (!_isStarted || _permissionCheckTimer != null || _locationSubscription != null) {
      return;
    }
    _log.fine('Location permission not granted yet. Waiting for permission...');
    _permissionCheckTimer = Timer.periodic(permissionPollInterval, (timer) async {
      _log.fine('Checking location permission...');
      if (!_isStarted) {
        timer.cancel();
        _permissionCheckTimer = null;
        return;
      }
      try {
        final permission = await _geolocatorPlatform.checkPermission();
        if (_isPermissionGranted(permission)) {
          timer.cancel();
          _permissionCheckTimer = null;
          _startLocationStream();
        }
      } catch (e, st) {
        _log.fine('Periodic permission check error', e, st);
      }
    });
  }

  void _startLocationStream() {
    if (!_isStarted || _locationSubscription != null) return;

    _permissionCheckTimer?.cancel();
    _permissionCheckTimer = null;

    _log.fine('Listening to position updates...');
    try {
      _locationSubscription = _geolocatorPlatform.getPositionStream().listen(
        (Position? position) {
          _motionData.position = position;
        },
        onError: (error, stackTrace) {
          _log.severe('Error listening to location stream', error, stackTrace);
          _locationSubscription?.cancel();
          _locationSubscription = null;
          _waitForPermission();
        },
        cancelOnError: true,
      );
    } catch (e, st) {
      _log.severe('Error starting location stream', e, st);
      _locationSubscription?.cancel();
      _locationSubscription = null;
      _waitForPermission();
    }
  }

  void _handleNotify() {
    if (_motionData.isComplete) {
      _motionDataListener?.onMotionData(_motionData);
      _motionData = MotionData();
    }
  }

  @override
  void stop() {
    _isStarted = false;
    _motionDataListener = null;
    _gyroSubscription?.cancel();
    _gyroSubscription = null;
    _accelerometerSubscription?.cancel();
    _accelerometerSubscription = null;
    _locationSubscription?.cancel();
    _locationSubscription = null;
    _permissionCheckTimer?.cancel();
    _permissionCheckTimer = null;
  }
}
