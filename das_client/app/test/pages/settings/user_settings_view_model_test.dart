import 'dart:async';

import 'package:app/model/font_size.dart';
import 'package:app/pages/settings/view_model/model/user_settings_model.dart';
import 'package:app/pages/settings/view_model/user_settings_view_model.dart';
import 'package:app/provider/local_key_value_store.dart';
import 'package:external_links/component.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../test_util.dart';
import 'user_settings_view_model_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ExternalLinksRepository>()])
void main() {
  late UserSettingsViewModel testee;
  late LocalKeyValueStore store;
  late StreamSubscription<UserSettingsModel> subscription;
  final states = <UserSettingsModel>[];

  Future<LocalKeyValueStore> createStore() async {
    final store = LocalKeyValueStore();
    await processStreams();
    return store;
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    store = await createStore();
    testee = UserSettingsViewModel(userSettings: store, externalLinksRepository: MockExternalLinksRepository());
    subscription = testee.model.listen(states.add);
    await processStreams();
  });

  tearDown(() async {
    await subscription.cancel();
    testee.dispose();
    store.dispose();
    states.clear();
  });

  test('fontSize_whenNothingStored_thenNormal', () async {
    // GIVEN / WHEN / THEN
    expect(states.last.fontSize, FontSize.normal);
  });

  test('updateFontSize_whenBig_thenModelEmitsBig', () async {
    // WHEN
    await testee.updateFontSize(.big);
    await processStreams();

    // THEN
    expect(states.last.fontSize, FontSize.big);
  });

  test('updateFontSize_whenBig_thenPersistedForNewStore', () async {
    // GIVEN
    await testee.updateFontSize(.big);

    // WHEN
    final newStore = await createStore();

    // THEN
    expect(newStore.fontSize, FontSize.big);
    newStore.dispose();
  });
}
