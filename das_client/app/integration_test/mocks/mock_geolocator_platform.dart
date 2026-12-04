import 'dart:async';

import 'package:geolocator/geolocator.dart';

class MockGeolocatorPlatform extends GeolocatorPlatform {
  LocationPermission permissionStatus = LocationPermission.whileInUse;
  LocationPermission? requestPermissionResult;
  bool appSettingsOpened = false;
  final positionStreamController = StreamController<Position>.broadcast();

  void setPermission(LocationPermission permission) {
    permissionStatus = permission;
  }

  @override
  Future<LocationPermission> checkPermission() async => permissionStatus;

  @override
  Future<LocationPermission> requestPermission() async {
    final result = requestPermissionResult ?? permissionStatus;
    permissionStatus = result;
    return result;
  }

  @override
  Future<bool> openAppSettings() async {
    appSettingsOpened = true;
    return true;
  }

  @override
  Future<bool> openLocationSettings() async {
    return true;
  }

  @override
  Future<bool> isLocationServiceEnabled() async => true;

  @override
  Stream<Position> getPositionStream({LocationSettings? locationSettings}) => positionStreamController.stream;

  @override
  Future<Position?> getLastKnownPosition({bool? forceLocationManager = false}) async => null;

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) async {
    return Position(
      longitude: 0,
      latitude: 0,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );
  }
}
