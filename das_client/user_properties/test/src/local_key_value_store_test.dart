import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_properties/component.dart';
import 'package:user_properties/src/repository/local_key_value_store.dart';

import 'local_key_value_store_test.mocks.dart';

@GenerateNiceMocks([MockSpec<UserIdProviderProperties>()])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LocalKeyValueStore testee;

  String prefsKey(UserPropertyKeys key, {String user = 'u12345'}) => '$user-${key.name}';

  String storedJson(UserPropertyKeys key, Object? value) =>
      jsonEncode({'key': key.name, 'value': value, 'lastUpdated': null});

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    final userIdProvider = MockUserIdProviderProperties();
    when(userIdProvider.call()).thenAnswer((_) async => 'u12345');
    testee = LocalKeyValueStore(userIdProvider: userIdProvider);
  });

  tearDown(() {
    testee.dispose();
  });

  test('set_whenCalled_thenPersistsUnderUserPrefixedKeyWithUtcTimestamp', () async {
    // GIVEN
    final now = DateTime.utc(2026, 10, 8, 12, 30);

    // WHEN
    await withClock(Clock.fixed(now), () => testee.set(UserPropertyKeys.showDecisiveGradient, false));

    // THEN
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys(), {prefsKey(UserPropertyKeys.showDecisiveGradient)});
    final result = testee.get(UserPropertyKeys.showDecisiveGradient, true);
    expect(result.value, false);
    expect(result.lastUpdated, now);
  });

  test('get_whenUserIdNotYetResolved_thenReturnsDefaultUntilResolved', () async {
    // GIVEN
    SharedPreferences.setMockInitialValues({
      prefsKey(UserPropertyKeys.showStationSignals): storedJson(
        UserPropertyKeys.showStationSignals,
        false,
      ),
    });
    testee.dispose();
    final userIdProvider = MockUserIdProviderProperties();
    when(userIdProvider.call()).thenAnswer((_) async => 'u12345');
    testee = LocalKeyValueStore(userIdProvider: userIdProvider);
    await testee.ready;

    // WHEN / THEN
    expect(testee.get(UserPropertyKeys.showStationSignals, true).value, true);

    await testee.getAllLocalUserProperties();
    expect(testee.get(UserPropertyKeys.showStationSignals, true).value, false);
  });

  test('clearUserProperties_whenAnotherUserHasValues_thenKeepsOtherUsersValues', () async {
    // GIVEN
    final otherUserIdProvider = MockUserIdProviderProperties();
    when(otherUserIdProvider.call()).thenAnswer((_) async => 'u2');
    final otherUserStore = LocalKeyValueStore(userIdProvider: otherUserIdProvider);
    await otherUserStore.set(UserPropertyKeys.showStationSignals, false);
    expect(await testee.getAllLocalUserProperties(), isEmpty);
    await testee.set(UserPropertyKeys.showStationSignals, true);

    // WHEN
    await testee.clearUserProperties();

    // THEN
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys(), {prefsKey(UserPropertyKeys.showStationSignals, user: 'u2')});
    otherUserStore.dispose();
  });

  test('getAllLocalUserProperties_whenSyncedAndLocalOnlyKeysStored_thenReturnsOnlySyncedKeys', () async {
    // GIVEN
    await testee.set(UserPropertyKeys.showStationSignals, false);
    await testee.set(UserPropertyKeys.companyCodes, ['1285']);
    await testee.set(UserPropertyKeys.lastSettingsRequestSuccessful, true);
    await testee.set(UserPropertyKeys.lastUserPropertiesSyncTimestamp, '2026-10-08T12:00:00.000Z');

    // WHEN
    final result = await testee.getAllLocalUserProperties();

    // THEN
    expect(
      result.map((it) => it.key),
      unorderedEquals([UserPropertyKeys.showStationSignals.name, UserPropertyKeys.companyCodes.name]),
    );
  });

  test('getAllLocalUserProperties_whenOneEntryIsCorrupt_thenSkipsOnlyThatEntry', () async {
    // GIVEN
    SharedPreferences.setMockInitialValues({
      prefsKey(UserPropertyKeys.showStationSignals): 'corrupt',
      prefsKey(UserPropertyKeys.showDecisiveGradient): storedJson(
        UserPropertyKeys.showDecisiveGradient,
        false,
      ),
    });
    testee.dispose();
    final userIdProvider = MockUserIdProviderProperties();
    when(userIdProvider.call()).thenAnswer((_) async => 'u12345');
    testee = LocalKeyValueStore(userIdProvider: userIdProvider);

    // WHEN
    final result = await testee.getAllLocalUserProperties();

    // THEN
    expect(result.map((it) => it.key), [UserPropertyKeys.showDecisiveGradient.name]);
  });
}
