import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:warnapp/src/data/motion_data.dart';
import 'package:warnapp/src/device_motion_data_service.dart';
import 'package:warnapp/src/motion_data_listener.dart';

class FakeGeolocatorPlatform extends GeolocatorPlatform {
  LocationPermission permission = LocationPermission.denied;
  final StreamController<Position> positionStreamController = StreamController<Position>.broadcast();
  int checkPermissionCallCount = 0;
  int getPositionStreamCallCount = 0;

  @override
  Future<LocationPermission> checkPermission() async {
    checkPermissionCallCount++;
    return permission;
  }

  @override
  Stream<Position> getPositionStream({LocationSettings? locationSettings}) {
    getPositionStreamCallCount++;
    return positionStreamController.stream;
  }
}

class TestMotionDataListener implements MotionDataListener {
  final List<MotionData> received = [];

  @override
  void onMotionData(MotionData data) {
    received.add(data);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeGeolocatorPlatform fakeGeolocator;
  late TestMotionDataListener listener;

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      (methodCall) async => null,
    );
    fakeGeolocator = FakeGeolocatorPlatform();
    listener = TestMotionDataListener();
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      null,
    );
    fakeGeolocator.positionStreamController.close();
  });

  DeviceMotionDataService createService({
    Duration pollInterval = const Duration(milliseconds: 50),
  }) {
    return DeviceMotionDataService(
      geolocatorPlatform: fakeGeolocator,
      permissionPollInterval: pollInterval,
    );
  }

  test('starts position stream immediately when permission is already granted', () async {
    fakeGeolocator.permission = LocationPermission.whileInUse;
    final service = createService();

    service.start(listener);
    await pumpEventQueue();

    expect(fakeGeolocator.getPositionStreamCallCount, 1);

    service.stop();
  });

  test('waits and does not start position stream when permission is denied initially', () async {
    fakeGeolocator.permission = LocationPermission.denied;
    final service = createService();

    service.start(listener);
    await pumpEventQueue();

    expect(fakeGeolocator.checkPermissionCallCount, 1);
    expect(fakeGeolocator.getPositionStreamCallCount, 0);

    service.stop();
  });

  test('starts position stream once permission is granted via periodic polling', () async {
    fakeGeolocator.permission = LocationPermission.denied;
    final service = createService(pollInterval: const Duration(milliseconds: 30));

    service.start(listener);
    await pumpEventQueue();
    expect(fakeGeolocator.getPositionStreamCallCount, 0);

    fakeGeolocator.permission = LocationPermission.always;
    await Future.delayed(const Duration(milliseconds: 70));
    await pumpEventQueue();

    expect(fakeGeolocator.getPositionStreamCallCount, 1);

    service.stop();
  });

  test('handles error on getPositionStream gracefully and resumes waiting', () async {
    fakeGeolocator.permission = LocationPermission.whileInUse;
    final service = createService(pollInterval: const Duration(milliseconds: 30));

    service.start(listener);
    await pumpEventQueue();
    expect(fakeGeolocator.getPositionStreamCallCount, 1);

    fakeGeolocator.permission = LocationPermission.denied;
    fakeGeolocator.positionStreamController.addError(
      const PermissionDeniedException('User denied permissions to access device location'),
    );
    await pumpEventQueue();

    // Now permission becomes available again
    fakeGeolocator.permission = LocationPermission.whileInUse;
    await Future.delayed(const Duration(milliseconds: 70));
    await pumpEventQueue();

    expect(fakeGeolocator.getPositionStreamCallCount, 2);

    service.stop();
  });

  test('stop cancels subscriptions and timer, preventing later start', () async {
    fakeGeolocator.permission = LocationPermission.denied;
    final service = createService(pollInterval: const Duration(milliseconds: 30));

    service.start(listener);
    await pumpEventQueue();

    service.stop();

    fakeGeolocator.permission = LocationPermission.whileInUse;
    await Future.delayed(const Duration(milliseconds: 70));
    await pumpEventQueue();

    expect(fakeGeolocator.getPositionStreamCallCount, 0);
  });
}
