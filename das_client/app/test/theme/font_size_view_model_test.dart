import 'dart:async';

import 'package:app/model/font_size.dart';
import 'package:app/provider/local_key_value_store.dart';
import 'package:app/theme/font_size_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../test_util.dart';

void main() {
  late FontSizeViewModel testee;
  late LocalKeyValueStore store;
  late StreamSubscription<FontSize> subscription;
  final states = <FontSize>[];

  Future<void> createTestee(Map<String, Object> initialValues) async {
    SharedPreferences.setMockInitialValues(initialValues);
    store = LocalKeyValueStore();
    testee = FontSizeViewModel(userSettings: store);
    subscription = testee.fontSize.listen(states.add);
    await processStreams();
  }

  tearDown(() async {
    await subscription.cancel();
    testee.dispose();
    store.dispose();
    states.clear();
  });

  test('fontSize_whenNothingStored_thenNormal', () async {
    // GIVEN / WHEN
    await createTestee({});

    // THEN
    expect(states, [FontSize.normal]);
    expect(testee.fontSizeValue, FontSize.normal);
  });

  test('fontSize_whenBigStoredBeforeStoreIsReady_thenEmitsBig', () async {
    // GIVEN / WHEN
    await createTestee({LocalKeyValueStoreKeys.fontSize.name: FontSize.big.name});

    // THEN
    expect(states.last, FontSize.big);
  });

  test('fontSize_whenChangedInStore_thenEmitsNewFontSize', () async {
    // GIVEN
    await createTestee({});

    // WHEN
    await store.set(.fontSize, FontSize.big.name);
    await processStreams();

    // THEN
    expect(states, [FontSize.normal, FontSize.big]);
  });
}
