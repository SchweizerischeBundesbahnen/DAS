import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:warnapp/src/data/motion_data.dart';
import 'package:warnapp/src/device_motion_data_service.dart';
import 'package:warnapp/src/motion_data_listener.dart';

import 'device_motion_data_service_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GeolocatorPlatform>(),
  MockSpec<MotionDataListener>(),
])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockGeolocatorPlatform mockGeolocator;
  late MockMotionDataListener mockListener;
  late StreamController<Position> positionStreamController;

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      (methodCall) async => null,
    );
    mockGeolocator = MockGeolocatorPlatform();
    mockListener = MockMotionDataListener();
    positionStreamController = StreamController<Position>.broadcast();
    when(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings')))
        .thenAnswer((_) => positionStreamController.stream);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      null,
    );
    positionStreamController.close();
  });

  DeviceMotionDataService createService({
    Duration pollInterval = const Duration(milliseconds: 50),
  }) {
    return DeviceMotionDataService(
      geolocatorPlatform: mockGeolocator,
      permissionPollInterval: pollInterval,
    );
  }

  test('start_whenPermissionAlreadyGranted_thenStartsPositionStreamImmediately', () async {
    // GIVEN
    when(mockGeolocator.checkPermission()).thenAnswer((_) async => .whileInUse);
    final service = createService();

    // WHEN
    service.start(mockListener);
    await pumpEventQueue();

    // THEN
    verify(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings'))).called(1);

    service.stop();
  });

  test('start_whenPermissionDeniedInitially_thenWaitsAndDoesNotStartStream', () async {
    // GIVEN
    when(mockGeolocator.checkPermission()).thenAnswer((_) async => .denied);
    final service = createService();

    // WHEN
    service.start(mockListener);
    await pumpEventQueue();

    // THEN
    verify(mockGeolocator.checkPermission()).called(1);
    verifyNever(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings')));

    service.stop();
  });

  test('start_whenPermissionGrantedViaPeriodicPolling_thenStartsPositionStream', () async {
    // GIVEN
    var checkCount = 0;
    when(mockGeolocator.checkPermission()).thenAnswer((_) async {
      checkCount++;
      return checkCount > 1 ? .always : .denied;
    });
    final service = createService(pollInterval: const Duration(milliseconds: 30));

    // WHEN
    service.start(mockListener);
    await pumpEventQueue();
    verifyNever(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings')));

    await Future.delayed(const Duration(milliseconds: 70));
    await pumpEventQueue();

    // THEN
    verify(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings'))).called(1);

    service.stop();
  });

  test('start_whenPositionStreamErrors_thenHandlesGracefullyAndResumesWaiting', () async {
    // GIVEN
    var checkCount = 0;
    when(mockGeolocator.checkPermission()).thenAnswer((_) async {
      checkCount++;
      return checkCount == 2 ? .denied : .whileInUse;
    });
    final service = createService(pollInterval: const Duration(milliseconds: 30));

    // WHEN
    service.start(mockListener);
    await pumpEventQueue();
    verify(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings'))).called(1);

    positionStreamController.addError(
      const PermissionDeniedException('User denied permissions to access device location'),
    );
    await pumpEventQueue();

    await Future.delayed(const Duration(milliseconds: 70));
    await pumpEventQueue();

    // THEN
    verify(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings'))).called(1);

    service.stop();
  });

  test('stop_whenCalled_cancelsSubscriptionsAndPreventsLaterStart', () async {
    // GIVEN
    when(mockGeolocator.checkPermission()).thenAnswer((_) async => .denied);
    final service = createService(pollInterval: const Duration(milliseconds: 30));

    service.start(mockListener);
    await pumpEventQueue();

    // WHEN
    service.stop();

    when(mockGeolocator.checkPermission()).thenAnswer((_) async => .whileInUse);
    await Future.delayed(const Duration(milliseconds: 70));
    await pumpEventQueue();

    // THEN
    verifyNever(mockGeolocator.getPositionStream(locationSettings: anyNamed('locationSettings')));
  });
}
