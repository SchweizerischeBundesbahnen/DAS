import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_properties/src/api/model/user_property_keys.dart';
import 'package:user_properties/src/api/model/user_property_model.dart';
import 'package:user_properties/src/provider/user_id_provider_properties.dart';

final _log = Logger('LocalKeyValueStore');

class LocalKeyValueStore({required this._userIdProvider}) {
  this {
    _ready = _init();
  }

  static final Set<String> syncedKeyNames = {
    for (final key in UserPropertyKeys.values)
      if (!_localOnlyKeys.contains(key)) key.name,
  };

  static const Set<UserPropertyKeys> _localOnlyKeys = {
    .lastSettingsRequestSuccessful,
    .lastSuccessfulSettingsTimestamp,
    .lastUserPropertiesSyncTimestamp,
  };

  late final SharedPreferences _prefs;
  late final Future<void> _ready;
  final UserIdProviderProperties _userIdProvider;
  final _rxChangedKey = BehaviorSubject<UserPropertyKeys?>.seeded(null);

  String? _userId;

  Stream<UserPropertyKeys?> get changedKey => _rxChangedKey.stream;

  Future<void> get ready => _ready;

  Future<void> _init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<String> _ensureUserId() async {
    final cached = _userId;
    if (cached != null) return cached;

    final userId = await _userIdProvider();
    _userId = userId;
    _rxChangedKey.add(null);
    return userId;
  }

  String _prefsKey(String userId, String key) => '$userId-$key';

  UserPropertyModel get<T>(UserPropertyKeys key, T defaultValue) =>
      _read(key.name) ?? UserPropertyModel(key: key.name, lastUpdated: null, value: defaultValue);

  Future<void> set<T>(UserPropertyKeys key, T value) async {
    await _ready;
    await put(
      UserPropertyModel(
        key: key.name,
        lastUpdated: clock.now().toUtc(),
        value: value,
      ),
    );
  }

  Future<void> put(UserPropertyModel model) async {
    await _ready;
    final userId = await _ensureUserId();

    if (model.value == null) {
      await _prefs.remove(_prefsKey(userId, model.key));
    } else {
      await _prefs.setString(_prefsKey(userId, model.key), jsonEncode(model.toJson()));
    }

    _rxChangedKey.add(UserPropertyKeys.values.asNameMap()[model.key]);
  }

  Future<void> delete(UserPropertyKeys key) async {
    await _ready;
    final userId = await _ensureUserId();
    await _prefs.remove(_prefsKey(userId, key.name));
    _rxChangedKey.add(key);
  }

  Future<List<UserPropertyModel>> getAllLocalUserProperties() async {
    await _ready;
    await _ensureUserId();
    return [
      for (final key in syncedKeyNames) ?_read(key),
    ];
  }

  Future<void> clearUserProperties() async {
    await _ready;
    final userId = await _ensureUserId();

    for (final key in syncedKeyNames) {
      await _prefs.remove(_prefsKey(userId, key));
    }
    await _prefs.remove(_prefsKey(userId, 'lastUserPropertiesSyncTimestamp'));

    _rxChangedKey.add(null);
  }

  UserPropertyModel? _read(String key) {
    final userId = _userId;
    if (userId == null) return null;

    try {
      final raw = _prefs.getString(_prefsKey(userId, key));
      if (raw == null) return null;

      final json = Map<String, dynamic>.from(jsonDecode(raw) as Map)..putIfAbsent('key', () => key);

      return UserPropertyModel.fromJson(json);
    } catch (e) {
      _log.warning('Failed to read user property for key=$key', e);
      return null;
    }
  }

  Future<void> setLastUserPropertiesSyncTimestamp(DateTime? timestamp) {
    return set(
      .lastUserPropertiesSyncTimestamp,
      timestamp?.toIso8601String(),
    );
  }

  void dispose() {
    _rxChangedKey.close();
  }
}
